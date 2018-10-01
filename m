From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Mon, 01 Oct 2018 23:24:24 +0000
Message-ID: <47594.rc221787025@nixpkgs.nixlore.dev>
In-Reply-To: <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev> <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#discussion_r221787025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    name = "sourtrail.tar.gz";
> +    url = "https://www.sourcetrail.com/downloads/${version}/linux/64bit";
> +    sha256 = "6f5fbbecc221e7165ecbf1c4d208e302dade4feea9d43eb3265521efc0a376e2";
> +  };
> +
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];

I have a simplified version using `autoPatchelfHook`: 
https://github.com/Mic92/nur-packages/blob/master/pkgs/sourcetrail/default.nix

This will be easier to maintain then manual patchelf/LD_LIBRARY_PATH.
