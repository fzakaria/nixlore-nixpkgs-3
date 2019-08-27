From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Tue, 27 Aug 2019 02:50:36 +0000
Message-ID: <66600.rc317873764@nixpkgs.nixlore.dev>
In-Reply-To: <66600.rc317423570@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev> <66600.rc317423570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#discussion_r317873764
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  name = "sasquatch";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/project/squashfs/squashfs/squashfs4.3/squashfs4.3.tar.gz";
> +    sha256 = "1xpklm0y43nd9i6jw43y2xh5zvlmj9ar2rvknh0bh7kv8c95aq0d";
> +  };
> +
> +  buildInputs = [ lzma lzo wget zlib ];

A residue of my trial and error process...
The install script on their GitHub uses `wget`; Not needed.
