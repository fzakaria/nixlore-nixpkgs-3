From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Fri, 15 Nov 2024 14:33:41 +0000
Message-ID: <73106.rc1843920102@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r1843920102
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -616,9 +622,11 @@ in {
>          # there is at least one "privileged" account that has a
>          # password or an SSH authorized key. Privileged accounts are
>          # root and users in the wheel group.
> -        assertion = !cfg.mutableUsers ->
> -          any id ((mapAttrsToList (_: cfg:
> -            (cfg.name == "root"
> +        # The check does not apply when users.disableLoginPossibilityAssertion

This seems to be an artefact of an earlier naming of the option.
This should be `users.allowNoPasswordLogin` if I'm not mistaken.
