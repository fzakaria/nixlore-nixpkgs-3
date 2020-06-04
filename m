From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimplugin-unison-syntax: init at 1.0M1c
Date: Thu, 04 Jun 2020 21:01:45 +0000
Message-ID: <67229.rc435546693@nixpkgs.nixlore.dev>
In-Reply-To: <67229.patch.c9b13ee17a7d@nixpkgs.nixlore.dev>
References: <67229@nixpkgs.nixlore.dev> <67229.patch.c9b13ee17a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67229#discussion_r435546693
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -260,6 +260,18 @@ self: super: {
> [...]
> +    version = "2019-08-21";
> +    src = fetchFromGitHub {
> +      owner = "unisonweb";
> +      repo = "unison";
> +      rev = "08effd4535d2f388d9548ed238755bb38d48175b";
> +      sha256 = "0kbx5h41hsqzmfq6kb2c3p3a59z0xjvwg6ixyv4gs0kwkj7bvdfj";
> +    };
> +    preInstall = "cd editor-support/vim";

This should be `postPatch`. It doesn't make a practical difference here as long as the build phase is empty, but it makes more sense semantically.
