From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfs-fuse: init at 20190723
Date: Thu, 15 Aug 2019 12:46:18 +0000
Message-ID: <66661.rc314291510@nixpkgs.nixlore.dev>
In-Reply-To: <66661.patch.3b23c5fdf10f@nixpkgs.nixlore.dev>
References: <66661@nixpkgs.nixlore.dev> <66661.patch.3b23c5fdf10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66661#discussion_r314291510
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/apfs-fuse/default.nix b/pkgs/tools/filesystems/apfs-fuse/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "sgan81";
> +    repo = "apfs-fuse";
> +    rev    = "309ecb030f38edac4c10fa741a004c5eb7a23e15";
> +    sha256 = "0wq6rlqi00m5dp5gbzy65i1plm40j6nsm7938zvfgx5laal4wzr2";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ fuse3 bzip2 zlib attr cmake ];

cmake should be a nativeBuildInput
