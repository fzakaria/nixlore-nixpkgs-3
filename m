From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: update debian patches url to snapshots.debian.org
Date: Sun, 24 Mar 2019 06:32:44 +0000
Message-ID: <58168.rc268419990@nixpkgs.nixlore.dev>
In-Reply-To: <58168.patch.bb821c65ff14@nixpkgs.nixlore.dev>
References: <58168@nixpkgs.nixlore.dev> <58168.patch.bb821c65ff14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58168#discussion_r268419990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -34,10 +34,12 @@ in stdenv.mkDerivation rec {
> [...]
> -        # (probably security) and updating to new tarball will apply them as well.
> +        # This URL should point to a stable location that does not easily
> +        # disappear.  In the past we were using `mirror://debian` but that
> +        # eventually causes the files to disappear.  While that was a good sign
> +        # for us to update our patch collection it does break reproducibility.
>          name = "systemd-debian-patches.tar.xz";
> -        url = mirror://debian/pool/main/s/systemd/systemd_239-12~bpo9+1.debian.tar.xz;
> +        url = http://snapshot.debian.org/archive/debian/20190301T035241Z/pool/main/s/systemd/systemd_239-12%7Ebpo9%2B1.debian.tar.xz;

backport: ad02408c7ba240f7a3cd4254b0d8849182c819b5
