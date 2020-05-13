From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Wed, 13 May 2020 20:32:22 +0000
Message-ID: <87219.rc424713801@nixpkgs.nixlore.dev>
In-Reply-To: <87219.rc422709125@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev> <87219.rc422709125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#discussion_r424713801
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -192,6 +193,17 @@ in
>          '';
>        };
>  
> +      logLinePrefix = mkOption {
> +        type = types.str;
> +        default = "[%p] ";

Oh! Sorry, I misunderstood you.

I don’t see any release notes in the last couple versions that seem to be relevant. Can you try specifically with postgres please? My theory is that maybe this wrapping into bash scripts that we do breaks something. What I see in my journal is that the PID that `journalctl` prints is always the same for `postgresql.service` and the PIDs printed by postgres itself are different.
