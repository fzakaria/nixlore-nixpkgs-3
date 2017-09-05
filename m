From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcxx-stdenv: fix for darwin
Date: Tue, 05 Sep 2017 20:25:36 +0000
Message-ID: <29034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29034
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building something with `llvmPackages.libcxxStdenv` on darwin fails.
```
In file included from /nix/store/lm7bpsys535kxfljlkpw23l9k3rvbsgl-cxx-main.cc:1:
In file included from /nix/store/0hfqkfzq503hhxmh0rqjaym23pyhlfcn-libc++-4.0.1/include/c++/v1/iostream:38:
In file included from /nix/store/0hfqkfzq503hhxmh0rqjaym23pyhlfcn-libc++-4.0.1/include/c++/v1/ios:215:
In file included from /nix/store/0hfqkfzq503hhxmh0rqjaym23pyhlfcn-libc++-4.0.1/include/c++/v1/iosfwd:90:
/nix/store/0hfqkfzq503hhxmh0rqjaym23pyhlfcn-libc++-4.0.1/include/c++/v1/wchar.h:133:77: error: use of undeclared identifier 'wcschr'
wchar_t* __libcpp_wcschr(const wchar_t* __s, wchar_t __c) {return (wchar_t*)wcschr(__s, __c);}
                                                                            ^
...
/nix/store/0hfqkfzq503hhxmh0rqjaym23pyhlfcn-libc++-4.0.1/include/c++/v1/string.h:78:13: note: candidate disabled: <no message provided>
      char* strchr(      char* __s, int __c) {return __libcpp_strchr(__s, __c);}
            ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29034
base-commit: 33c99ab2fb637dd37de92d898f82523b8f3a76b8
