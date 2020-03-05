From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 05:46:01 +0000
Message-ID: <80402.rc388088647@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r388088647
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    runHook preUnpack
> +
> +    # avoid usage of appimage's runner option --appimage-extract
> +    mkdir ${pname}-${version}
> +    7z x $src -o${pname}-${version}
> +
> +    runHook postUnpack
> +  '';

Since i've fixed the appimageTools.extract function, i'd recommend to use it instead :+1: ( see #81572 )
And since 7z doesn't preserve file attribute, i change to unsquashfs that's perfect.
