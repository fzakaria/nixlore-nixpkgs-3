From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: 1.44.5 -> 1.45.0
Date: Tue, 12 Mar 2019 23:33:57 +0000
Message-ID: <57229.rc264925272@nixpkgs.nixlore.dev>
In-Reply-To: <57229.rc264757988@nixpkgs.nixlore.dev>
References: <57229@nixpkgs.nixlore.dev> <57229.rc264757988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57229#discussion_r264925272
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -34,12 +35,11 @@ stdenv.mkDerivation rec {
> [...]
> +  doCheck = true;
>  
> -  # hacky way to make it install *.pc
>    postInstall = ''
> -    make install-libs
> -    rm "$out"/lib/*.a
> +    # avoid cycle between outputs
> +    mv $out/lib/${pname}/e2scrub_all_cron $bin/bin/

It doesn't appear to be-- we don't `install-crontab` which would be the only reference to it AFAICT.  Perhaps we could remove it but it doesn't hurt anything by keeping it either... :)
