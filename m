From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Sat, 14 Aug 2021 19:29:10 +0000
Message-ID: <73106.rc688983202@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r688983202
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -473,14 +475,15 @@ in {
> [...]
> +    users.allowNoPasswordLogin = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Do not require that at least the `root` user or a user in the `wheel` group can log in using 
> +        a password or an SSH key.
> +      '';
> +    };

Neither name nor description make it clear that this is about disabling an assertion.
How about `users.disableLoginPossibilityAssertion`?

The assertion message can mention this option, to improve discoverability.
