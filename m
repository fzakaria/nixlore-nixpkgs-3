From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 13:55:13 +0000
Message-ID: <67233.rc317358407@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353676@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317358407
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

Well actually I haven't had the chance yet to ask the developer about it but I've tested the program with this version of urwidtrees and it seems to be working. [I've asked @rnduser upstream as for the matter](https://github.com/rndusr/stig/issues/120) and I hope he'll be responsive.

@timokau In case a certain bug will arise because of this different dependency version, how would it be possible to overcome that within Nixpkgs' Python infrastructure?
