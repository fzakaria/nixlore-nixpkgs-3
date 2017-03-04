From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undmg: 1.0.2 -> 1.0.3
Date: Sat, 04 Mar 2017 09:45:20 +0000
Message-ID: <23462.rc104284640@nixpkgs.nixlore.dev>
In-Reply-To: <23462.patch.d12df18235ce@nixpkgs.nixlore.dev>
References: <23462@nixpkgs.nixlore.dev> <23462.patch.d12df18235ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23462#discussion_r104284640
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/undmg/default.nix b/pkgs/tools/archivers/undmg/default.nix
> @@ -1,27 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1pxqw92h2w75d4jwiihwnkhnsfk09cddh3flgrqwh9r3ry14fgbb";
> +    
>    };
>  
>    buildInputs = [ zlib bzip2 ];
>  
> -  setupHook = ./setup-hook.sh;

Why did you remove the `setupHook`? It enables packages fetch `dmg` sources when this package is added to their buildInputs (eg. [musescore](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/musescore/darwin.nix#L14-L19)).
