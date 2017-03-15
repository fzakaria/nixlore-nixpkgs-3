From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various python
Date: Wed, 15 Mar 2017 18:11:27 +0000
Message-ID: <22873.rc106242746@nixpkgs.nixlore.dev>
In-Reply-To: <22873.rc101900051@nixpkgs.nixlore.dev>
References: <22873@nixpkgs.nixlore.dev> <22873.rc101900051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22873#discussion_r106242746
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -417,15 +417,16 @@ in {
> [...]
>        url = "mirror://pypi/a/altair/${name}.tar.gz";
> -      sha256 = "024drhmiw8w3dl7dbal0pvnlfd3sv4n1rqywv2jb488b3fzm704r";
> +      sha256 = "05c47dm20p7m0017p2h38il721rxag1q0457dj7whp0k8rc7qd1n";
>      };
> -
> +    # Tests try to execute notebooks that aren't tests:
> +    # TypeError: calling <function tutorial at 0x7fffe1bb8048> returned None, not a test
> +    doCheck = false;

figured it out, needs a UTF locale as well, hope this translates to hydra (works locally).
