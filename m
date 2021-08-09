From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users:added users.allowLoginless
Date: Mon, 09 Aug 2021 13:21:39 +0000
Message-ID: <73106.rc685186976@nixpkgs.nixlore.dev>
In-Reply-To: <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
References: <73106@nixpkgs.nixlore.dev> <73106.patch.07abf6942f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73106#discussion_r685186976
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -473,14 +475,15 @@ in {
> [...]
> -    };
>  
> +    users.allowLoginless = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to allow being locked out of your system by not allowing
> +        login to any administrator user.

This phrasing makes it sound strange that this option even exists (why would you ever want to allow being locked out of your system?).

Maybe something like:
```suggestion
        Do not require that at least the `root` user or a user in the `wheel` group can log in using 
        a password or an SSH key.
```
