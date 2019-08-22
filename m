From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Thu, 22 Aug 2019 00:55:38 +0000
Message-ID: <67206.rc316459421@nixpkgs.nixlore.dev>
In-Reply-To: <67206.patch.ab6ada01f70f@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev> <67206.patch.ab6ada01f70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#discussion_r316459421
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -1,71 +1,123 @@
> [...]
> +  '';
>  
> -    # PECL::oci8 will not build without this
> -    # this symlink only exists in dist zipfiles for some platforms
> -    ln -sfn $out/lib/libclntsh${extLib}.12.1 $out/lib/libclntsh${extLib}
> +  postFixup = optionalString stdenv.isDarwin ''
> +    for exe in "$out/bin/"* ; do
> +      install_name_tool -add_rpath "$lib/lib" "$exe"

Fails on `darwin` with:
```
error: install_name_tool: for: /nix/store/5101r9nqdllbzh55li3wxqpfq3bv4r1q-oracle-instantclient-18.1.0.0.0/bin/sqlplus64 (for architecture x86_64) option "-add_rpath /nix/store/6y9iajkh445l1ap7ha0ppkp8bldh4hgr-oracle-instantclient-18.1.0.0.0-lib/lib" would duplicate path, file already has LC_RPATH for: /nix/store/6y9iajkh445l1ap7ha0ppkp8bldh4hgr-oracle-instantclient-18.1.0.0.0-lib/lib
builder for '/nix/store/lbqpg5w9q27l3041ljsr1mnimzkld5k2-oracle-instantclient-18.1.0.0.0.drv' failed with exit code 1
```
