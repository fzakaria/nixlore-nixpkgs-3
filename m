From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 15:20:08 +0000
Message-ID: <67233.rc317364903@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353676@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317364903
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "stig";
> +    rev = "v${version}";
> +    sha256 = "076rlial6h1nhwdxf1mx5nf2zld5ci43cadj9wf8xms7zn8s6c8v";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "urwidtrees>=1.0.3dev0" "urwidtrees"

@rnduser said it should be Ok to use version 1.0.2 of urwidtrees, as the need to switch to it was due to an [issue](https://github.com/pazz/urwidtrees/issues/35) which is resolved in 1.0.2 as well.

I'm marking this one as resolved while I've added an appropriate comment near the `postPatch` attribute.
