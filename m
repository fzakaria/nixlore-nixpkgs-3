From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: replace gnome-doc-utils with itstool
Date: Sun, 03 Nov 2019 11:25:36 +0000
Message-ID: <72246.rc341846740@nixpkgs.nixlore.dev>
In-Reply-To: <72246.patch.555d824e31b6@nixpkgs.nixlore.dev>
References: <72246@nixpkgs.nixlore.dev> <72246.patch.555d824e31b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72246#discussion_r341846740
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
> @@ -30,14 +30,19 @@ stdenv.mkDerivation rec {
> [...]
>    patches =
>      [ ./keep-path.patch
>        # Obtain XML resources from XML catalog (patch adapted from gtk-doc)
>        ./respect-xml-catalog-files-var.patch
>        dots_in_usernames
> +      # Allow building with itstool
> +      (fetchpatch {
> +        url = https://github.com/shadow-maint/shadow/commit/945e17e3def4867b2e08300900ac7ff0eb589b15.patch;

```suggestion
        url = "https://src.fedoraproject.org/rpms/shadow-utils/raw/36709cd2d7efbd1eb5969c4b09bd53ffb8ad3574/f/shadow-4.6-use-itstool.patch";
```
