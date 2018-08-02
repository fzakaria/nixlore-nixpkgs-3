From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Thu, 02 Aug 2018 16:19:36 +0000
Message-ID: <44367.rc207288921@nixpkgs.nixlore.dev>
In-Reply-To: <44367.rc207288062@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev> <44367.rc207288062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#discussion_r207288921
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -2,15 +2,18 @@
> [...]
>  , swig
>  , ncurses
>  , pam
>  , buildPackages
>  }:
>  
> +assert withPerl -> perl.meta.availible or false;
> +assert withPython -> python.meta.availible or false;

Isn't this redundant? It will throw an error anyway if not.
