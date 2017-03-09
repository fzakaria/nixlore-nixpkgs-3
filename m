From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python.md
Date: Thu, 09 Mar 2017 15:47:51 +0000
Message-ID: <23669.rc105195460@nixpkgs.nixlore.dev>
In-Reply-To: <23669.patch.49f5ebb2bac9@nixpkgs.nixlore.dev>
References: <23669@nixpkgs.nixlore.dev> <23669.patch.49f5ebb2bac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23669#discussion_r105195460
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -744,6 +744,29 @@ Consider the packages `A` and `B` that depend on each other. When packaging `B`,
> [...]
> +  nixpkgs.config.packageOverrides = super: {
> +    pythonPackages = super.pythonPackages.override {
> +      overrides = self: super: {
> +        bepasty-server = super.bepasty-server.overrideAttrs ( oldAttrs: {
> +          src = pkgs.fetchgit {
> +            url = "https://github.com/bepasty/bepasty-server";
> +            sha256 = "9ziqshmsf0rjvdhhca55sm0x8jz76fsf2q4rwh4m6lpcf8wr0nps";
> +            #sha256 = "5ziqshmsf0rjvdhhca55sm0x8jz76fsf2q4rwh4m6lpcf8wr0nps";

remove old urls and fix indentation
