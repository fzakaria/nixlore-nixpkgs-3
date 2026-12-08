From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Tue, 08 Dec 2026 14:30:14 +0000
Message-ID: <599227.rc4842304425@nixpkgs.nixlore.dev>
In-Reply-To: <599227.patch.4e014ea69ddb@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev> <599227.patch.4e014ea69ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#discussion_r4842304425
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208143014.l54L9Zrl-rU7RuN1AAVNxGjqzinlqPF2e1J1dBOIYu0@z>

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -1,32 +1,276 @@
> [...]
> +  bpkg,
> +  fetchurl,
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +let
> +  # Nix operates in a sandbox so we need to fetch each required build2 package archive.
> +  bpkgArchives = [

Please move all the dependencies into a seperate file that nix can reference.
