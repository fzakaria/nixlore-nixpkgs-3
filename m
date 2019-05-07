From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: init at 3.5.0
Date: Tue, 07 May 2019 06:11:44 +0000
Message-ID: <61065.rc281472893@nixpkgs.nixlore.dev>
In-Reply-To: <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
References: <61065@nixpkgs.nixlore.dev> <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61065#discussion_r281472893
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/doge/default.nix b/pkgs/misc/doge/default.nix
> @@ -0,0 +1,21 @@
> +with import <nixpkgs> {};

Instead of importing `<nixpkgs>` you should have a function declaration, like: `{ stdenv, python3Packages, etc }`

And then you need to add it to `all-packages.nix`.
