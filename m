From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 12 May 2019 08:05:16 +0000
Message-ID: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Starting with version 4.7 clang code model is the default method for supporting QOL services as is:
code completion, syntactic and semantic highlighting, diagnostics with fixits and integrated Clang-Tidy and Clazy checks, follow symbol, outline of symbols, tooltips, renaming of local symbols.

For future releases of qtc clang code model support is esssential need.

###### Things done

- Clang:
  - Built as build dependency from [vendor](https://code.qt.io/cgit/clang/) branches, that's why:
    - Clazy included to build and builds as plugin
    - Clazy and Clang-tidy added to driver, so they may be invoked in runtime as plugins through clang arguments
  - QtCreator:
  - Patched regexp for includes path of clang lib++ (to include paths like libc++-version/include, was libc++/include)
  - Added llvm/libclang dependencies for clang code model
  - Added clang dependencies for runtime analysis.
  - Added substitutes to clang clang*.pr* for qmake to find llvm/clang libraries and includes
  - Added substitutes to correct clazy plugin name. That changed with clang 8 release. [Bug in archlinux tracker](https://bugs.archlinux.org/task/62221). [Fixed in upstream but didn't make to release](https://code.qt.io/cgit/qt-creator/qt-creator.git/commit/src/plugins/clangtools/clangtidyclazyrunner.cpp?id=53c407bc0c87e0b65b537bf26836ddd8e00ead82).
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
###### How clang-tools and clang-code-model functionallity was tested
1. Create shell.nix:
   ```nix
   with import <nixpkgs> {};
   
   {  
       environment = stdenvNoCC.mkDerivation {
       name = "dev_environment";
       buildInputs = [ qt5.full qtcreator cmake gcc8 clang_8 gdb boost libpqxx xterm bashInteractive 
   llvmPackages.libcxx];
     };
   }
   ```
   clang_8 is optional as qtcreator will still find it.
1. Clone [test project](https://github.com/tfc/nix_cmake_example)
1. Launch nix-shell: `nix-shell -I nixpkgs=../nixpkgs --pure --keep LD_LIBRARY_PATH`
nixpkgs path is path to my nixpkgs fork with this changes.
1. Launch qtcreator: `qtcreator`, if debug of clang-model is needed: `QT_LOGGING_RULES=qtc.clang*=true LIBCLANG_TIMING=1 qtcreator`
1.  In settings create 2 kits: 1 for clang and 1 for gcc,
1. Test that project is successfully building with this kits. And that after opening c++ source file there is no popups with errors.
1. Launch clang tools analysis (In top menu Analysis->Clang-Tidy and Clazy...->Analyze) and check that there is warnings from diagnostic and no errors in application output tab `11:40:47: Clang-Tidy and Clazy finished: Processed 3 files successfully, 0 failed.`.

### Update:
Rebased and tested on 03 june 2019 - reason is qtcreator was updated to 4.9.1 in master.
### Update2:
As @abbradar adviced, i removed all changes that was made to system clang, added qt vendor clang version as build dependency. After testing all looks good: clang code model working with both clang and gcc compilers set in project kit. Clang-tidy and clazy checks also works like they should.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61348
base-commit: 7fe8e5181ab9d88f08cfe084a8c76db5b7b67cf0
