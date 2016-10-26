From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Wed, 26 Oct 2016 15:29:01 +0000
Message-ID: <19898.rc85150490@nixpkgs.nixlore.dev>
In-Reply-To: <19898@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r85150490
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/icommands.nix b/pkgs/tools/filesystems/irods/icommands.nix
> @@ -0,0 +1,64 @@
> [...]
> + 
> +  buildInputs = [ bzip2 zlib cmake gnumake cppzmq libarchive avro-cpp jansson zeromq openssl llvmPackages.libcxx kerberos boost irods ];
> +
> +  propagateBuildInputs = [ boost ];
> +
> +  enableParallelBuilding = true;
> +
> +  src = [ ( fetchFromGitHub {

Indentation doesn't feel idiomatic here. Also `src` is typically a single value, whereas `srcs` gets treated as a list.
