From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Sat, 09 Nov 2019 08:55:38 +0000
Message-ID: <71529.rc344435399@nixpkgs.nixlore.dev>
In-Reply-To: <71529.patch.72624919e331@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.patch.72624919e331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r344435399
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-aesmd/generic-2.3.1-2.7.0.nix b/pkgs/os-specific/linux/intel-aesmd/generic-2.3.1-2.7.0.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    AESM_PATH=$out/opt/intel/libsgx-enclave-common/aesm
> +    mkdir -p $out/etc
> +    cp -rf $AESM_PATH/conf/aesmd.conf $out/etc/aesmd.conf
> +
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath ${lib.makeLibraryPath (with pkgs; [ stdenv.cc.cc.lib openssl protobuf3_0 ])}:$AESM_PATH \

Is it not possible to compile it from source?
