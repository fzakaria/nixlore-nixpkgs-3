From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shoko: Specify service user
Date: Sat, 02 Jan 2027 01:51:07 +0000
Message-ID: <610358.rc5120050559@nixpkgs.nixlore.dev>
In-Reply-To: <610358.rc5119590253@nixpkgs.nixlore.dev>
References: <610358@nixpkgs.nixlore.dev> <610358.rc5119590253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610358#discussion_r5120050559
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102015107.0nlgIUe0FYOqRZkPMhgEWxLuvtmqL67AFbkCCXXGTD8@z>

> diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
> @@ -80,7 +85,7 @@ in
>        serviceConfig = {
>          Type = "simple";
>  
> -        DynamicUser = true;
> +        User = cfg.user;

Adding an option without adding a default user and using `DynamicUser` alongside is very ambiguous. Preferably, `DynamicUser` is removed and `User` and `Group` specified instead. Alongisde a top level `users.{groups,users} = mkIf # ...` entry you get the common practice throughout nixpkgs. See [Jellyfin's module](https://github.com/NixOS/nixpkgs/blob/11059ad89cac3bcc4be50a035eeceb52e0545eec/nixos/modules/services/misc/jellyfin.nix#L496-L505) for a good reference.
