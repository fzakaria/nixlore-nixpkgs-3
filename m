From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Wed, 21 Aug 2019 22:09:28 +0000
Message-ID: <67206.rc316424028@nixpkgs.nixlore.dev>
In-Reply-To: <67206.rc316243573@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev> <67206.rc316243573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#discussion_r316424028
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -1,71 +1,130 @@
> [...]
> +
> +    # provide alias
> +    ln -sfn $out/bin/sqlplus $out/bin/sqlplus64
>  
>      # PECL::oci8 will not build without this
>      # this symlink only exists in dist zipfiles for some platforms
> -    ln -sfn $out/lib/libclntsh${extLib}.12.1 $out/lib/libclntsh${extLib}
> +    ln -sfn $lib/lib/libclntsh${extLib}.12.1 $lib/lib/libclntsh${extLib}

building on current master and `readelf -d` at the `oci8.so` shows it only needs the following libraries:

```
 0x0000000000000001 (NEEDED)             Shared library: [libclntsh.so.12.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
```

so we can drop the `libclntsh.so` symlink.

However, there's another problem in `phpPackages.oci8` - it didn't handle oracle-instantclient being a split derivation. Will upload a patch fixing this.
