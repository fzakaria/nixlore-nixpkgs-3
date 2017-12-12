From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 12 Dec 2017 15:33:47 +0000
Message-ID: <30882.rc156401086@nixpkgs.nixlore.dev>
In-Reply-To: <30882.patch.d1a6e26d4934@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.patch.d1a6e26d4934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r156401086
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfsidmap/default.nix b/pkgs/development/libraries/libnfsidmap/default.nix
> @@ -2,16 +2,18 @@
> [...]
>    };
>  
> -  preConfigure =
> -    ''
> -      configureFlags="--with-pluginpath=$out/lib/libnfsidmap"
> -    '';
> +  configureFlags = [
> +    "--with-pluginpath=$out/lib/libnfsidmap"

This literally passes `--with-pluginpath=$out/lib/libnfsidmap` to configure, i.e. the variable doesn't get expanded.
