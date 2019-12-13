From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 13 Dec 2019 01:44:12 +0000
Message-ID: <72060.rc357452798@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r357452798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/sanoid/default.nix b/pkgs/tools/backup/sanoid/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --prefix PATH : "${makeBinPath [ "/run/booted-system/sw" zfs ]}"
> +  '';
> +
> +  meta = {
> +    description = "A policy-driven snapshot management tool for ZFS filesystems";
> +    homepage = "https://github.com/jimsalterjrs/sanoid";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ lopsided98 ];

`meta.platforms` is missing.
