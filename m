From: "Yoquec" <Yoquec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smithy-language-server: 0.9.0 -> 0.10.0
Date: Mon, 14 Dec 2026 18:54:11 +0000
Message-ID: <599664.rc4918463382@nixpkgs.nixlore.dev>
In-Reply-To: <599664.rc4865219245@nixpkgs.nixlore.dev>
References: <599664@nixpkgs.nixlore.dev> <599664.rc4865219245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599664#discussion_r4918463382
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
> @@ -52,6 +60,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = writeShellScript "update-smithy-language-server" ''
> +    ${lib.getExe nix-update} smithy-language-server
> +    $(nix-build -A smithy-language-server.mitmCache.updateScript --no-out-link)
> +  '';

Good point. I took this originally from the [Grimmory package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/gr/grimmory/package.nix#L91-L94), but I don't remember if standalone `nix-update` also updated the Gradle hashes for the mitmCache.

I tried running it again, but smithy v0.11.0 just got released, and its using Gradle 9.0 features that make the build fail. I don't have access to my personal laptop to take a deeper look, so I'll tackle it around EOW.
