From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Mon, 09 Aug 2021 13:21:51 +0000
Message-ID: <73106.rc685187126@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r685187126
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -578,7 +581,8 @@ in {
>          # there is at least one "privileged" account that has a
>          # password or an SSH authorized key. Privileged accounts are
>          # root and users in the wheel group.
> -        assertion = !cfg.mutableUsers ->
> +        # Both allowLoginless and mutableUsers should be false to trigger the check

```suggestion
        # Both allowLoginless and mutableUsers should be false to trigger the check.
```
