From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Sat, 21 Aug 2021 08:13:37 +0000
Message-ID: <73106.rc693323573@nixpkgs.nixlore.dev>
In-Reply-To: <73106.rc685182949@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.rc685182949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r693323573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -473,14 +475,15 @@ in {
> [...]
> -    security.initialRootPassword = mkOption {
> -      type = types.str;
> -      default = "!";
> -      example = "";
> -      visible = false;
> -    };
>  
> +    users.allowLoginless = mkOption {

What about ssh keys though? Loginless is more accurate, even if not obvious.
