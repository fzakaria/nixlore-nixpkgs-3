From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Sun, 30 Jan 2022 22:45:14 +0000
Message-ID: <73106.rc795262579@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r795262579
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -473,14 +475,17 @@ in {
> [...]
> -    };
>  
> +    users.allowNoPasswordLogin = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Disable checking that at least the `root` user or a user in the `wheel` group can log in using 
> +        a password or an SSH key.

This should be docbook; use `<literal>` instead of backticks
