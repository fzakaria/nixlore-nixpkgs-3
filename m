From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odpic: init at 2.3.2
Date: Thu, 07 Jun 2018 16:12:34 +0000
Message-ID: <41354.rc193806422@nixpkgs.nixlore.dev>
In-Reply-To: <41354.patch.f4434bef8bb2@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev> <41354.patch.f4434bef8bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354#discussion_r193806422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/odpic/default.nix b/pkgs/development/libraries/odpic/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  libPath = stdenv.lib.makeLibraryPath
> +    [ oracle-instantclient ];
> +
> +  dontPatchELF = true;
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  postFixup = ''
> +    patchelf --set-rpath "${libPath}" $out/lib/libodpic.so

`stdenv.hostPlatform.extensions.sharedLibrary` instead of `so`
