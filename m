From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: replace gnome-doc-utils with itstool
Date: Sun, 03 Nov 2019 11:25:17 +0000
Message-ID: <72246.rc341846730@nixpkgs.nixlore.dev>
In-Reply-To: <72246.patch.555d824e31b6@nixpkgs.nixlore.dev>
References: <72246@nixpkgs.nixlore.dev> <72246.patch.555d824e31b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72246#discussion_r341846730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
> @@ -30,14 +30,19 @@ stdenv.mkDerivation rec {
> [...]
>      ];
>  
>    patches =
>      [ ./keep-path.patch
>        # Obtain XML resources from XML catalog (patch adapted from gtk-doc)
>        ./respect-xml-catalog-files-var.patch
>        dots_in_usernames
> +      # Allow building with itstool

```suggestion
      # Allow building with itstool
      # https://github.com/shadow-maint/shadow/pull/184
```
