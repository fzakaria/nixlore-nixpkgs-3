From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 2.3.4 -> 2.4.1
Date: Sat, 28 Apr 2018 10:54:59 +0000
Message-ID: <39566.rc184849630@nixpkgs.nixlore.dev>
In-Reply-To: <39566.rc184549849@nixpkgs.nixlore.dev>
References: <39566@nixpkgs.nixlore.dev> <39566.rc184549849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39566#discussion_r184849630
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
> @@ -2,14 +2,14 @@
> [...]
>    src = fetchurl {
>      url = "https://download.owncloud.com/desktop/stable/owncloudclient-${version}.tar.xz";
> -    sha256 = "1fpi1mlp2b8sx2993b4mava5c6qw794dmlayih430299z1l9wh49";
> +    sha256 = "4462ae581c281123dc62f3604f1aa54c8f4a60cd8157b982e2d76faac0f7aa23";
>    };
>  
> -  patches = [ ../nextcloud-client/find-sql.patch ];
> +  patches = [ ./find-sql.patch ];

Well... I made the version bump based on the 2.3.4 version currently in 18.03 stable. This is based on the Enterprise Version from owncloud.com, but there is no way to pull requests. The opensource Standard Edition is the one you mention as upstream repo but it has a different structure and the patch above does not apply. Should we switch to the Standard Edition? (It seems the Enterprise Version has more features, but I don't really care as I'm using only basic functionalities). Maybe @qknight has a take on this?
