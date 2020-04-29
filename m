From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Wed, 29 Apr 2020 18:36:07 +0000
Message-ID: <86316.rc417528335@nixpkgs.nixlore.dev>
In-Reply-To: <86316.rc417509666@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.rc417509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r417528335
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -13,9 +13,11 @@
>  , pcre2
>  , gettext
>  , ncurses
> -, python3
>  , cmake
>  
> +, usePython ? true # used for autocompletion generation from manpages and browser config editing
> +, python3 ? null

Only reason I opted for `python3.pkgs` is because it's already there; they appear to be the same thing:

```
pkgs/top-level/all-packages.nix
9525:  python3Packages = python3.pkgs;
```

To clarify: your suggestion would be to add `python3Packages` to the top-level args? Or maybe add `sphinx` and modify the `callPackage` to have `inherit (python3Packages) sphinx;`...

EDIT: The other reason I used `python3.pkgs` is because of a conversation I had on IRC with infinisil: https://logs.nix.samueldr.com/nixos/2020-04-21#1587440170-1587440701;
