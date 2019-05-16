From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g2o: init at 2019-04-07
Date: Thu, 16 May 2019 01:13:25 +0000
Message-ID: <61344.rc284507806@nixpkgs.nixlore.dev>
In-Reply-To: <61344.rc284505163@nixpkgs.nixlore.dev>
References: <61344@nixpkgs.nixlore.dev> <61344.rc284505163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61344#discussion_r284507806
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/g2o/default.nix b/pkgs/development/libraries/g2o/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ eigen suitesparse ];
> +
> +  meta = {
> +    description = "A General Framework for Graph Optimization";
> +    homepage = "https://github.com/RainerKuemmerle/g2o";

The OpenSLAM-org repo is abandoned and has not been updated since 2013. The OpenSLAM page claims (near the bottom) that this is the stable release, and RainerKuemmerle's repo is the development version. This may have been true at one time, but there have been more than 1000 commits over 6 years to the new repo since the "stable release", so it doesn't really make sense to use the abandoned repo.

I also decided not to use the OpenSLAM page as the homepage because it contains outdated information and does not describe the software in its current state.
