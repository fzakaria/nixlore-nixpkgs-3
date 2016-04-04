From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: doesn't compile due to broken luajit/lpeg
Date: Mon, 04 Apr 2016 13:30:55 +0000
Message-ID: <14442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14442
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Compilation of neovim fails finding luajit with lpeg

```
-- Checking Lua interpreter /nix/store/crrdz73q5pbgaj4dai816jf0hwg3ls1v-luajit-2.1.0-beta1/bin/luajit
-- [/nix/store/crrdz73q5pbgaj4dai816jf0hwg3ls1v-luajit-2.1.0-beta1/bin/luajit] The 'lpeg' lua package is required for building Neovim
-- Checking Lua interpreter /nix/store/crrdz73q5pbgaj4dai816jf0hwg3ls1v-luajit-2.1.0-beta1/bin/lua
-- [/nix/store/crrdz73q5pbgaj4dai816jf0hwg3ls1v-luajit-2.1.0-beta1/bin/lua] The 'lpeg' lua package is required for building Neovim
CMake Error at CMakeLists.txt:372 (message):
  A suitable Lua interpreter was not found.
```
### Steps to reproduce

Happens on PR #13575 and locally for the same commit.
## Technical details
- System: 16.09.git.4f3efd4M (Flounder
- Nix version: 1.11.2
- Nixpkgs version: See #13575

/cc @jagajaga @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14442
