From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kisslicer: init at 1.6.2
Date: Thu, 02 Nov 2017 16:58:19 +0000
Message-ID: <30595.rc148595700@nixpkgs.nixlore.dev>
In-Reply-To: <30595.rc148394847@nixpkgs.nixlore.dev>
References: <30595@nixpkgs.nixlore.dev> <30595.rc148394847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30595#discussion_r148595700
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

Generally speaking it is best not to override the phases field since it is controlling fairly low level stuff within stdenv and it is easy to miss something. The recommendation I've seen is to instead disable the phases that are not needed. In this case to have
```
  configurePhase = ":";
  dontBuild = true;
```
instead of `phases = [ … ];`. Don't ask me why there is no `dontConfigure`.

In any case, I believe the phases you have set is OK so I'll merge as is. Can also sort it out later if any problem ever arises.
