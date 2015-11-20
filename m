From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DYLD_LIBRARY_PATH removed when set in the shell.nix
Date: Fri, 20 Nov 2015 15:12:32 +0000
Message-ID: <11171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11171
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If on OSX I have a shell.nix with:
``` nix
with (import <nixpkgs> {});
stdenv.mkDerivation {
   name = "something";
   buildInputs = [R];
   SOME_VAR = ''${R}/lib/R/lib'';
   DYLD_LIBRARY_PATH = ''${R}/lib/R/lib'';
}
```
and start the shell, $SOME_VAR exists but not $DYLD_LIBRARY_PATH. It is handled specifically and removed before the shell is launched?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11171
