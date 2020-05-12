From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres: Do not log timestamp
Date: Tue, 12 May 2020 12:37:23 +0000
Message-ID: <87219.rc423698162@nixpkgs.nixlore.dev>
In-Reply-To: <87219.rc422709125@nixpkgs.nixlore.dev>
References: <87219@nixpkgs.nixlore.dev> <87219.rc422709125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87219#discussion_r423698162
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

Journal only shows (and records, IIUC) the PID of the main process, while postgres spawns and logs from a lot of subprocesses.

To be honest, I am not exactly sure if this is how it is supposed to work, i.e. why journalctl always shows the PID of the parent process – I would expect it to save the PID of the process that _actually_ wrote the message. This might be something worth looking into later.
