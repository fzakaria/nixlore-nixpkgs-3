From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Sat, 14 Aug 2021 19:28:31 +0000
Message-ID: <73106.rc688983142@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r688983142
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -578,7 +581,8 @@ in {
>          # there is at least one "privileged" account that has a
>          # password or an SSH authorized key. Privileged accounts are
>          # root and users in the wheel group.
> -        assertion = !cfg.mutableUsers ->
> +        # Both allowLoginless and mutableUsers should be false to trigger the check.
> +        assertion = !(cfg.mutableUsers || cfg.allowNoPasswordLogin) ->

```suggestion
        # The check does not apply when users.disableLoginPossibilityAssertion
        # The check does not apply when users.mutableUsers
        assertion = !cfg.mutableUsers -> !cfg.allowNoPasswordLogin ->
```

I don't feel particularly strongly about the refactor, but the comment should be clearer.
