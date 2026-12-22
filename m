From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 08:40:51 +0000
Message-ID: <604293.rc5014118142@nixpkgs.nixlore.dev>
In-Reply-To: <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.patch.59d9608863a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5014118142
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222084051.kDoMoA-hflVe5PzqSKubxraMx-9jnxUizrGx2UEGPYg@z>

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

```suggestion
    CARGO_PROFILE_RELEASE_LTO = "thin";
    CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
    PUMPKIN_MINECRAFT_SERVER_JAR = minecraft-server-jar;
```

Don't remove the comments here, its not clear why this is the case.
