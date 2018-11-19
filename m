From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Mon, 19 Nov 2018 22:57:25 +0000
Message-ID: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to #50596, which refactors the `androidenv` implementation.

For patching various ELF files, a similar implementation to `autoPatchelfHook` was introduced there and after talking with @svanderburg, I went on to improve the hook in a way so that it's possible to be also used for `androidenv`, which also makes it less confusing for users having two things doing roughly the same but are named similarly.

Essentially, these changes make it easier to use only the `autoPatchelf` command without automatically patching *all* the build outputs.

For example:
```nix
with import <nixpkgs> {}; stdenv.mkDerivation {
  name = "foo";
  ...
  nativeBuildInputs = [ autoPatchelfHook ];
  dontAutoPatchelf = true;
  postPatch = ''
    autoPatchelf foo
    autoPatchelf --no-recurse bar
  '';
}
```
The `--no-recurse` flag here only patches files within the `bar` directory but not files in subdirectories like `bar/a/b/c`.

In order to make sure these changes do not break existing users of this hook, I've tested it using the following Nix expression and looking for symbol lookup errors:
```nix
with import ./. { config.allowUnfree = true; };

runCommand "test-executables" {
  drvs = [
    anydesk cups-kyodialog3 elasticsearch franz gurobi
    masterpdfeditor oracle-instantclient powershell reaper
    sourcetrail teamviewer unixODBCDrivers.msodbcsql17 virtlyst
    vk-messenger wavebox zoom-us nomachine-client polar-bookshelf
  ];
} ("for i in $drvs; do for b in $i/bin/*; do " +
   "[ -x \"$b\" ] && timeout 10 \"$b\" || :; done; done")
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50802
base-commit: 3ad838adcf280d346046949d57981ee8a7839fe6
