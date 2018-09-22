From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sat, 22 Sep 2018 17:41:27 +0000
Message-ID: <47059.rc219677945@nixpkgs.nixlore.dev>
In-Reply-To: <47059.rc219677161@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev> <47059.rc219677161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#discussion_r219677945
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix b/pkgs/desktops/gnome-3/extensions/gsconnect/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    sha256 = "070i8cyc4xi44j7pcdggpnhppchysmdj6i59vcnpy27rgkpgdwx6";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      inherit sshfs openssl which;
> +      python3 = python3.withPackages [ python3.pkgs.pygobject3 ];

This line fails on my system:
```
error: attempt to call something which is not a function but a list, at /home/etu/code/nixpkgs/pkgs/development/interpreters/python/with-packages.nix:3:19
(use '--show-trace' to show detailed location information)
```
