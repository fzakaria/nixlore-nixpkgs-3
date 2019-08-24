From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stig: init at 0.10.1a0
Date: Sat, 24 Aug 2019 15:27:44 +0000
Message-ID: <67233.rc317365143@nixpkgs.nixlore.dev>
In-Reply-To: <67233.rc317353676@nixpkgs.nixlore.dev>
References: <67233@nixpkgs.nixlore.dev> <67233.rc317353676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67233#discussion_r317365143
X-GitHub-Login: timokau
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

Great, thanks for clarifying with upstream. Please link that issue in a code comment so future readers know the justification.

> In case a certain bug will arise because of this different dependency version, how would it be possible to overcome that within Nixpkgs' Python infrastructure?

Unfortunately that's not easy currently. Also see [some of this discussion](https://discourse.nixos.org/t/scaling-the-python-package-set-in-nixpkgs/3749). The options are basically
- update the nixpkgs dependency
- patch the package or otherwise work around the bugs / clearly communicate to the user that some of the functionality is not expected to work.
