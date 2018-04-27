From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blobfuse: init at 1.0.1-RC-Preview
Date: Fri, 27 Apr 2018 10:02:15 +0000
Message-ID: <39073.rc184644621@nixpkgs.nixlore.dev>
In-Reply-To: <39073.patch.9479237045f9@nixpkgs.nixlore.dev>
References: <39073@nixpkgs.nixlore.dev> <39073.patch.9479237045f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39073#discussion_r184644621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/blobfuse/default.nix b/pkgs/tools/filesystems/blobfuse/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  buildInputs = [ cmake curl gnutls libgcrypt libuuid fuse ];
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Mount an Azure Blob storage as filesystem through FUSE";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

Do you want to maintain this package?  https://nixos.wiki/wiki/Nixpkgs#Becoming_a_Nixpkgs_maintainer
