From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minishift: add openshift input
Date: Fri, 16 Nov 2018 22:19:40 +0000
Message-ID: <50477.rc234364922@nixpkgs.nixlore.dev>
In-Reply-To: <50477.rc234363046@nixpkgs.nixlore.dev>
References: <50477@nixpkgs.nixlore.dev> <50477.rc234363046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50477#discussion_r234364922
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minishift/default.nix b/pkgs/applications/networking/cluster/minishift/default.nix
> @@ -24,13 +24,19 @@ in buildGoPackage rec {
>  
>    nativeBuildInputs = [ pkgconfig go-bindata makeWrapper ];
>    buildInputs = [ glib gtk3 libappindicator-gtk3 gpgme ostree libselinux btrfs-progs lvm2 ];
> +  propagatedBuildInputs = [ openshift ];

removed -- and no change in behavior.
