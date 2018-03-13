From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Tue, 13 Mar 2018 21:08:36 +0000
Message-ID: <36927.rc174284942@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174284942
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,433 @@
> [...]
> +            default = "";
> +          };
> +
> +          postInit = mkOption {
> +            type = types.lines;
> +            description = ''
> +              Shell commands to run after
> +              <command>borg init</command>.

Maybe say that this runs every time the job runs. Or change the backup job script template so that "borg init" is only invoked once, followed by postInit hook. I'd prefer the latter.
