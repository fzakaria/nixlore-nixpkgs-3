From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Thu, 15 Mar 2018 23:02:25 +0000
Message-ID: <36927.rc174958099@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174958099
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,492 @@
> [...]
> +            '';
> +            default = "lz4";
> +            example = "auto,lzma";
> +          };
> +
> +          exclude = mkOption {
> +            type = with types; listOf str;
> +            description = "Exclude paths matching any of the given patterns";

Missing dot. Perhaps add "See 'borg help patterns' for pattern syntax"?
