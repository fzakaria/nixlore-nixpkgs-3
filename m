From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 21 May 2018 12:04:47 +0000
Message-ID: <39482.rc189570024@nixpkgs.nixlore.dev>
In-Reply-To: <39482.rc189552391@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.rc189552391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189570024
X-GitHub-Login: Mic92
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

But then the server would run as root, right? If it can be avoided network-facing services should not run as root.
