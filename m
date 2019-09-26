From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tks: init at 1.0.32
Date: Thu, 26 Sep 2019 18:29:33 +0000
Message-ID: <69341.rc328763517@nixpkgs.nixlore.dev>
In-Reply-To: <69341.rc327578437@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev> <69341.rc327578437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341#discussion_r328763517
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tks/default.nix b/pkgs/applications/office/tks/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    url = "https://debian.catalyst.net.nz/catalyst/dists/stable/catalyst/binary-amd64/tks_${version}_all.deb";
> +    sha256 = "b4e288fd1068adbe0cbef12e0a916df20a785d90f7773e862b3c9f3b9528afb6";
> +  };
> +
> +  nativeBuildInputs = [ dpkg makeWrapper ];
> +  buildInputs = [ perlEnv ];
> +
> +  unpackPhase = "dpkg-deb -x ${src} .";

@Mic92 I'll try, but the Debian build system is … not the easiest to pull apart.

@peterhoeg That repo is years out of date.
