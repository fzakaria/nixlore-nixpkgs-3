From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add armv7a-linux system
Date: Thu, 06 Dec 2018 22:21:40 +0000
Message-ID: <51628.rc239636841@nixpkgs.nixlore.dev>
In-Reply-To: <51628.rc239552743@nixpkgs.nixlore.dev>
References: <51628@nixpkgs.nixlore.dev> <51628.rc239552743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51628#discussion_r239636841
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -13,6 +13,7 @@
>        "x86_64-linux" = import ./bootstrap-files/x86_64.nix;
>        "armv5tel-linux" = import ./bootstrap-files/armv5tel.nix;
>        "armv6l-linux" = import ./bootstrap-files/armv6l.nix;
> +      "armv7a-linux" = import ./bootstrap-files/armv7l.nix;

They're identical instruction sets. It should be safe to use these bootstrap tools for any version of armv7. In fact, I would argue that we shouldn't even provide armv7 bootstrap and instead use armv5 for all arm32 bootstrapping. Each new version of arm is a superset of the previous version. That's not the case with aarch64 as some CPUs don't support 32-bit mode.
