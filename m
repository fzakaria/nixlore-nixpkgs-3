From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minishift: add openshift input
Date: Fri, 16 Nov 2018 22:10:50 +0000
Message-ID: <50477.rc234363046@nixpkgs.nixlore.dev>
In-Reply-To: <50477.patch.264346bd8c0c@nixpkgs.nixlore.dev>
References: <50477@nixpkgs.nixlore.dev> <50477.patch.264346bd8c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50477#discussion_r234363046
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minishift/default.nix b/pkgs/applications/networking/cluster/minishift/default.nix
> @@ -24,13 +24,19 @@ in buildGoPackage rec {
>  
>    nativeBuildInputs = [ pkgconfig go-bindata makeWrapper ];
>    buildInputs = [ glib gtk3 libappindicator-gtk3 gpgme ostree libselinux btrfs-progs lvm2 ];
> +  propagatedBuildInputs = [ openshift ];

This is IMHO not needed because minishift will already have openshift in its PATH. This would include openshift in all buildInputs of packages depending on minishift.
