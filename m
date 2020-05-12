From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Tue, 12 May 2020 23:00:40 +0000
Message-ID: <87219.rc424081570@nixpkgs.nixlore.dev>
In-Reply-To: <87219.rc422709125@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev> <87219.rc422709125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#discussion_r424081570
X-GitHub-Login: Ma27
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

not sure if I'm misunderstanding you, but I meant that the PID of the process producing the line is shown in the line and not the PID of the main process of a unit.
