From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 18:57:41 +0000
Message-ID: <57760.rc266211558@nixpkgs.nixlore.dev>
In-Reply-To: <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.patch.c3e17e7d764c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266211558
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jcal/default.nix b/pkgs/development/libraries/jcal/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "jcal";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "fzerorubigd";
> +    repo = "jcal";
> +    rev = "v${version}";
> +    sha256 = "1b2nm499wcbpp2xim30b6sazkcg901cfr75qigclschj5rns6s9w";

This hash is incorrect now that the release tarball is being used. You probably didn't see this because you already had the old one downloaded under this hash (a bit of a common gotcha with fixed-output derivations). It should be `0m3g3rf0ycv2dsfn9y2472fa3r0yla8pfqk6gq00nrscsc3pp4zf` now, which you can verify by putting in a nonexistent hash :)
