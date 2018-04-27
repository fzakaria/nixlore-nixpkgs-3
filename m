From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blobfuse: init at 1.0.1-RC-Preview
Date: Fri, 27 Apr 2018 09:11:47 +0000
Message-ID: <39073.rc184632853@nixpkgs.nixlore.dev>
In-Reply-To: <39073.patch.9479237045f9@nixpkgs.nixlore.dev>
References: <39073@nixpkgs.nixlore.dev> <39073.patch.9479237045f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39073#discussion_r184632853
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/blobfuse/default.nix b/pkgs/tools/filesystems/blobfuse/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "Azure";
> +    repo   = "azure-storage-fuse";
> +    rev    = "v${version}";
> +    sha256 = "143rxgfmprir4a7frrv8llkv61jxzq50w2v8wn32vx6gl6vci1zs";
> +  };
> +
> +  buildInputs = [ cmake curl gnutls libgcrypt libuuid fuse ];

`cmake` should be in `nativeBuildInputs` as it needs to be executed on the build platform.
