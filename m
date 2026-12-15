From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Tue, 15 Dec 2026 22:16:36 +0000
Message-ID: <602925.rc4937683514@nixpkgs.nixlore.dev>
In-Reply-To: <602925.rc4937409533@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.rc4937409533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4937683514
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
> @@ -20,6 +21,10 @@ buildGoModule (finalAttrs: {
>  
>    vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
>  
> +  patches = lib.optionals (stdenv.hostPlatform == "aarch64-linux") [

applying the patch unconditionally now and fetching it from that commit
