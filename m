From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:23:27 +0000
Message-ID: <26924.rc124554817@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124554817
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
> +
> +    # Create a shell script to run the VM in the proper environment.
> +    #
> +    # These wrapper puts all relevant libraries into the
> +    # LD_LIBRARY_PATH. This is important because various C code in the VM
> +    # and Smalltalk code in the image will search for them there.
> +    mkdir -p $out/bin
> +    chmod u+w $out/bin

I'd prefer non-differential rights. I.e. chmod 0XXX for some values of XXX.
