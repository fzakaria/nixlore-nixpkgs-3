From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme.sh: init at 2.7.8
Date: Thu, 12 Apr 2018 19:56:59 +0000
Message-ID: <38856.rc181203243@nixpkgs.nixlore.dev>
In-Reply-To: <38856.patch.424870f05677@nixpkgs.nixlore.dev>
References: <38856@nixpkgs.nixlore.dev> <38856.patch.424870f05677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38856#discussion_r181203243
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -414,6 +414,8 @@ with pkgs;
>  
>    acct = callPackage ../tools/system/acct { };
>  
> +  acme_sh = callPackage ../tools/admin/acme.sh { };

`acme-sh` would be preferable, for the attribute, folder name and package name. See [Package Naming in Nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-package-naming):

> Dashes in the package name should be preserved in new variable names, rather than converted to underscores or camel cased — e.g., http-parser instead of http_parser or httpParser. The hyphenated style is preferred in all three package names.
