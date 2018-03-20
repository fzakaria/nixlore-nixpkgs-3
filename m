From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Tue, 20 Mar 2018 18:46:46 +0000
Message-ID: <37254.rc175882798@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.ca6cf4a6375d@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.ca6cf4a6375d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r175882798
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -15,16 +15,26 @@
> [...]
> +
> +, # Whetherto build terminfo.
> +  enableTerminfo ? !targetPlatform.isWindows
>  
>  , version ? "8.5.20180118"
> +, ghcRevision ? "e1d4140be4d2a1508015093b69e1ef53516e1eb6"
> +, ghcSha256 ? "1gdcr10dd968d40qgljdwx9vfkva3yrvjm9a4nis7whaaac3ag58"
> +, ghcFlavour ? ""

Better to do `ghcFlavour ? if targetPlatform != hostPlatform then "perf-cros" else ""`
