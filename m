From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Wed, 21 Aug 2019 15:15:06 +0000
Message-ID: <67206.rc316243573@nixpkgs.nixlore.dev>
In-Reply-To: <67206.patch.ab6ada01f70f@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev> <67206.patch.ab6ada01f70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#discussion_r316243573
X-GitHub-Login: aanderse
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

`12.1` would need to be updated here I imagine.
