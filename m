From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kisslicer: init at 1.6.2
Date: Wed, 01 Nov 2017 21:51:41 +0000
Message-ID: <30595.rc148394847@nixpkgs.nixlore.dev>
In-Reply-To: <30595.patch.1c92e3997276@nixpkgs.nixlore.dev>
References: <30595@nixpkgs.nixlore.dev> <30595.patch.1c92e3997276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30595#discussion_r148394847
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kisslicer/default.nix b/pkgs/tools/misc/kisslicer/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    stdenv.cc.cc
> +    libX11
> +  ];
> +
> +in stdenv.mkDerivation rec {
> +  inherit version name;
> +
> +  src = fetchurl {

I'd suggest to use
```
src = fetchzip {
  url = "http://www.kisslicer.com/uploads/1/5/3/8/15381852/kisslicer_linux64_1.6.2_release.zip";
  sha256 = "blahblahblah";
  stripRoot = false;
};
```
since then you can remove the custom `unpackPhase`.
