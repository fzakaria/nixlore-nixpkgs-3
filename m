From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Wed, 23 Dec 2026 00:16:51 +0000
Message-ID: <604293.rc5025809233@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014118142@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014118142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5025809233
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223001651.o8VQ4JiAD23f3_ZGi5fOXRq28_yLFMhGQI84f4sZk5k@z>

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -16,41 +33,39 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  doCheck = true;
>    # ice_socket_uses_the_shared_udp_port binds a UDP socket on 127.0.0.1
>    __darwinAllowLocalNetworking = true;
>  
>    env = {
> -    # reduce peak RAM usage during the build
>      CARGO_PROFILE_RELEASE_LTO = "thin";

No, we have nothing to do with the Pumpkin repo. Therefor its unnecessary to remove my comments.
