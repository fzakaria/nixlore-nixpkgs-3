From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Sun, 08 Dec 2019 19:03:06 +0000
Message-ID: <75103.rc355207188@nixpkgs.nixlore.dev>
In-Reply-To: <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355207188
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,87 @@
> [...]
> +        StandardError = "journal";
> +        NotifyAccess = "main";
> +        User = cfg.user;
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == defaultUser) {
> +      ${defaultUser} = {

If you want to keep the static user, please use `isSystemUser =  true;` for the user so the UID gets allocated from the proper range.
