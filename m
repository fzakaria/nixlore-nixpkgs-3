From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: 0.9.1 -> 0.9.4
Date: Sun, 21 Oct 2018 06:44:49 +0000
Message-ID: <48691.rc226850486@nixpkgs.nixlore.dev>
In-Reply-To: <48691.rc226618442@nixpkgs.nixlore.dev>
References: <48691@nixpkgs.nixlore.dev> <48691.rc226618442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48691#discussion_r226850486
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dragonfly-reverb/default.nix b/pkgs/applications/audio/dragonfly-reverb/default.nix
> @@ -5,8 +5,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchgit {

This:
```
  src = fetchFromGitHub {
    owner = "michaelwillis";
    repo = "dragonfly-reverb";
    rev = "0.9.3";
    sha256 = "0a1zj58bgfg5gpzn50bywv3hzh8rfign7gazi2r6wrn9ky71xyb7";
  };
``` 
doesn't build:
```
make[1]: Leaving directory '/build/source/freeverb3'
make -C dpf/dgl
make[1]: *** dpf/dgl: No such file or directory.  Stop.
make: *** [Makefile:15: libs] Error 2
```

I create [an issue](https://github.com/michaelwillis/dragonfly-reverb/issues/29).
