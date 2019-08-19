From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua fails to build when cross-compiling
Date: Mon, 19 Aug 2019 07:08:57 +0000
Message-ID: <66742.c522442163@nixpkgs.nixlore.dev>
In-Reply-To: <66742@nixpkgs.nixlore.dev>
References: <66742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66742#issuecomment-522442163
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it with an overlay!

```nix
let
  fixedLua = lua: stdenv: (lua.overrideAttrs (oldAttrs: {
    makeFlags = oldAttrs.makeFlags ++ [
      "CC=${stdenv.hostPlatform.config}-gcc"
      "RANLIB=${stdenv.hostPlatform.config}-ranlib"
    ];
  })).overrideAttrs (oldAttrs: {
    configurePhase = ''
      makeFlagsArray+=("AR=${stdenv.hostPlatform.config}-ar rcu")
    '';
  });
in self: super: {
  lua5_1 = fixedLua super.lua5_1 self.stdenv;
  lua5_2 = fixedLua super.lua5_2 self.stdenv;
  lua5_2_compat = fixedLua super.lua5_2_compat self.stdenv;
  lua5_3 = fixedLua super.lua5_3 self.stdenv;
  lua5_3_compat = fixedLua super.lua5_3_compat self.stdenv;
}
```

I'll make a patch to nixpkgs very soon and close the issue myself! (could someone assign this to me if possible?)
