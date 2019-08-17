From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua fails to build when cross-compiling
Date: Sat, 17 Aug 2019 19:28:49 +0000
Message-ID: <66742.c522264286@nixpkgs.nixlore.dev>
In-Reply-To: <66742@nixpkgs.nixlore.dev>
References: <66742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66742#issuecomment-522264286
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat with some hacking (it was very weird but I think I solved it now!) I seem to be able to carry on. As a workaround, I used the following overlay:
```nix
let
  target = "armv7l-linux";
  host = "i686-linux";
  fixedLuaJIT = (import <nixpkgs> {
    crossSystem = { system = target; };
    localSystem = { system = host; };
  });
in self: super: {
  # Replacing LuaJIT with a fixed version.
  luajit = fixedLuaJIT;
  # Some programs depend on Lua. We replace Lua here.
  # This list is obviously incomplete!
  highlight = super.highlight.override { lua = fixedLuaJIT; };
  prosody = super.prosody.override { lua5 = fixedLuaJIT; };
  # UPD: some sort of API incompatibility?
  #nmap = super.nmap.override { lua5_3 = fixedLuaJIT; };
}
```
