From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-overlayfs: init at 0.2
Date: Sun, 30 Dec 2018 12:24:15 +0000
Message-ID: <53072.rc244532684@nixpkgs.nixlore.dev>
In-Reply-To: <53072.patch.f1f9543768b8@nixpkgs.nixlore.dev>
References: <53072@nixpkgs.nixlore.dev> <53072.patch.f1f9543768b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53072#discussion_r244532684
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-overlayfs/default.nix b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    name = "fuse-overlayfs-${version}";
> +
> +    src = fetchTarball {
> +      url = "https://github.com/containers/fuse-overlayfs/archive/v${version}.tar.gz";
> +      sha256 = "0a9ix8rqjs5r28jsriyiv4yq7iilmv69x05kf23s1ihzrvrfkl08";
> +    };
> +
> +    buildInputs = [ autoreconfHook pkgconfig fuse3 ];

`autoreconfHook pkgconfig` should go to `nativeBuildInputs` as they are executed during build.
