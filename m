From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Mon, 31 Dec 2018 13:28:16 +0000
Message-ID: <53123.rc244584735@nixpkgs.nixlore.dev>
In-Reply-To: <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244584735
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12,23 +12,12 @@
>  , overrides ? (self: super: {})
>  }:
>  
> -with pkgs.lib;
> +with pkgs.lib; with python.passthru;

this likely causes trouble (has e.g. `pkgs` attribute) and needs to be replaced with an inherit selecting specific items.
