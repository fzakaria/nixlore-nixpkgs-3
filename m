From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Mon, 23 Aug 2021 09:15:53 +0000
Message-ID: <73106.rc693801660@nixpkgs.nixlore.dev>
In-Reply-To: <73106.rc685182949@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.rc685182949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r693801660
X-GitHub-Login: edolstra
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

I mean, I can't really parse "loginless". Maybe invert the meaning and rename to `requireLoginUser`?
