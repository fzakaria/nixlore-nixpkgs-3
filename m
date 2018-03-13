From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Tue, 13 Mar 2018 23:05:57 +0000
Message-ID: <36927.rc174312003@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc174284269@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc174284269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174312003
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,433 @@
> [...]
> +              See <command>borg help placeholders</command>
> +              for a list of placeholders replaced by borg.
> +            '';
> +          };
> +
> +          startAt = mkOption {
> +            type = with types; either str (listOf str);
> +            example = "hourly";

`daily` is a good default.
