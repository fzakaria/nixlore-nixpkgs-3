From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sun, 18 Mar 2018 20:45:01 +0000
Message-ID: <36927.rc175303030@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175303030
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,582 @@
> [...]
> +            description = ''
> +              Shell commands to run before the backup.
> +              This can for example be used to mount file systems.
> +            '';
> +            default = "";
> +            example = ''
> +              # In case you need to know the exact archive name
> +              archiveName="foobar-$(date +%Y%m%dT%H%M%S)"

I see that in the current version of this PR, "archiveName" is sometimes the base archive name, and sometimes the full archive name (with datetime suffix). On some level, this confuses me. How do you feel about having separate names? (I guess you didn't opt for my "archiveBaseName" before for a reason, but I'd like to hear your thoughts.)
