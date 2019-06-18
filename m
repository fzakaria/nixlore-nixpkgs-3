From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsync: init at 1.2.6
Date: Tue, 18 Jun 2019 11:11:19 +0000
Message-ID: <63164.rc294735402@nixpkgs.nixlore.dev>
In-Reply-To: <63164.patch.5672a51a805c@nixpkgs.nixlore.dev>
References: <63164@nixpkgs.nixlore.dev> <63164.patch.5672a51a805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63164#discussion_r294735402
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/grsync/default.nix b/pkgs/applications/misc/grsync/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, dee, gtk2, intltool, libdbusmenu-gtk2, libunity, pkg-config, rsync }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.2.6";
> +  pname = "grsync";
> +
> +  src = fetchurl {
> +    url = "https://kent.dl.sourceforge.net/project/grsync/grsync-${version}.tar.gz";

Please use the mirror url
```suggestion
    url = "mirror://sourceforge/grsync/grsync-${version}.tar.gz";
```
besides that, LGTM
