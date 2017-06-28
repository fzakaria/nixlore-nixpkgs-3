From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:21:54 +0000
Message-ID: <26924.rc124554394@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124554394
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
> 
> -    # disable parameter expansion to forward all arguments unprocessed to the VM
> +  installPhase = ''
> +    # Install in working directory and then copy
> +    make install-squeak install-plugins prefix=$(pwd)/products
> +
> +    # Copy binaries & rename from 'squeak' to 'pharo'
> +    mkdir -p $out

$out can contain spaces with a different store location, right? So, that needs to be quoted.
