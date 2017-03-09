From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python.md
Date: Thu, 09 Mar 2017 15:27:33 +0000
Message-ID: <23669.rc105189697@nixpkgs.nixlore.dev>
In-Reply-To: <23669.patch.49f5ebb2bac9@nixpkgs.nixlore.dev>
References: <23669@nixpkgs.nixlore.dev> <23669.patch.49f5ebb2bac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23669#discussion_r105189697
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -744,6 +744,24 @@ Consider the packages `A` and `B` that depend on each other. When packaging `B`,
> [...]
>  
> +### How to override a Python package from `configuration.nix`?
> +
> +If you need to change a package's attribute(s) from `configuration.nix` you could do:
> +
> +```nix
> +  nixpkgs.config.packageOverrides = super: {
> +    pythonPackages = super.pythonPackages // { bepasty-server = super.python27Packages.bepasty-server.overrideAttrs (oldAttrs: {

not quite sure if we should recommend this, since this will not affect dependent python packages. A better approach is this, I believe:

```
pythonPackages = super.pythonPackages.override {
  overrides = self: super: {
    bepasty-server = super.bepasty-server.overrideAttrs { ... }
  };
}
```
