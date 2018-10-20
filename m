From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minishift: init at 1.25.0
Date: Sat, 20 Oct 2018 20:06:37 +0000
Message-ID: <48736.rc226838451@nixpkgs.nixlore.dev>
In-Reply-To: <48736.rc226838073@nixpkgs.nixlore.dev>
References: <48736@nixpkgs.nixlore.dev> <48736.rc226838073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48736#discussion_r226838451
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/minishift/default.nix b/pkgs/applications/networking/cluster/minishift/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  buildInputs = [ glib gtk3 libappindicator-gtk3 gpgme ostree libselinux btrfs-progs lvm2 ];
> +
> +  goPackagePath = "github.com/minishift/minishift";
> +  subPackages = [ "cmd/minishift" ];
> +
> +  postPatch = ''
> +    substituteInPlace vendor/github.com/containers/image/storage/storage_image.go \
> +      --replace 'nil, diff' 'diff'

Yeah, but this seems to be fixed on master.
