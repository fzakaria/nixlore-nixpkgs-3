From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the missing pyjson5 module
Date: Thu, 07 Nov 2019 16:45:13 +0000
Message-ID: <72974.rc343756414@nixpkgs.nixlore.dev>
In-Reply-To: <72974@nixpkgs.nixlore.dev>
References: <72974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72974#discussion_r343756414
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9062,6 +9062,10 @@ in
>    # Should eventually be moved inside Python interpreters.
>    python-setup-hook = callPackage ../development/interpreters/python/setup-hook.nix { };
>  
> +  pyjson5 = callPackage ../development/python-modules/pyjson5 {

Things from pkgs/development/python-modules can not go to all-packages.nix, put those in python-packages.nix instead
