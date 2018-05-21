From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 21 May 2018 11:14:42 +0000
Message-ID: <39482.rc189560724@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc189552391@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc189552391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189560724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -74,47 +80,56 @@ in
> [...]
> +        chmod 700 /run/meguca/start
>        '';
> 
>        serviceConfig = {
> -        PermissionsStartOnly = true;
>          Type = "forking";
> -        User = "meguca";
> -        Group = "meguca";

The meguca user is no longer necessary, since it's running in /run/.
Actually, it was never really necessary, I don't know why I added it to begin with.
If it's part of some standard, I'll re-add.
