From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arrow-cpp uses @rpath/libarrow.13.dylib rather than /nix
Date: Tue, 02 Jul 2019 11:13:53 +0000
Message-ID: <64133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64133
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On macOS arrow-cpp produces a library which has "id" "@rpath/libarrow.13.dylib". This seems to be different from all the other libraries I have which use an actual path starting with "/nix" and an executable linking against such a library fails to load at runtime.

Fixing by hand the path with:

```
install_name_tool -id /nix/path/to/libarrow.13.dylib /nix/path/to/libarrow.13.dylib
```

fixes the issue and the executable linking to it works as expected.
Is there anything particular which should be done to relocate the id of a dynamic library which needs to be explicitly done in nix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64133
