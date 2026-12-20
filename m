From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Sun, 20 Dec 2026 23:43:09 +0000
Message-ID: <603906.rc4995639465@nixpkgs.nixlore.dev>
In-Reply-To: <603906.rc4989520265@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.rc4989520265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4995639465
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220234309.OCfttjKMRaGFjw1Wv8QG4FUwPwOKWWRdzEIqunAvpLs@z>

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -513,7 +523,7 @@ stdenv.mkDerivation {
>    ]
>    ++ lib.optionals (lib.versionAtLeast version "10" && hasRuntime) [
>      "--with-system-libs"
> -    "brotli"
> +    "all"

Yeah, I think we'll need to do this.  stage1 builds are currently failing and this is probably why.
