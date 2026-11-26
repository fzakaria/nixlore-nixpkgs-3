From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Thu, 26 Nov 2026 11:04:34 +0000
Message-ID: <593357.rc4707442119@nixpkgs.nixlore.dev>
In-Reply-To: <593357.patch.4bcaf1e201f3@nixpkgs.nixlore.dev>
References: <593357@nixpkgs.nixlore.dev> <593357.patch.4bcaf1e201f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593357#discussion_r4707442119
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126110434.iS3XgTQO5BOSQJNUZe0Zziq9l7h6tEQUEGq1UrJPPeM@z>

> diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
> @@ -71,17 +74,18 @@ in
> [...]
>  }).overrideAttrs
>    (attrs: {
>      postInstall =
>        (attrs.postInstall or "")
>        + lib.optionalString stdenv.hostPlatform.isLinux ''
> -        for dir in $out/clion/plugins/clion-radler/DotFiles/linux-*; do
> +        backend="$out/clion/plugins/clion-radler/DotFiles"
> +        # Azure Artifacts authentication only enables the MSAL broker on Windows.

Perhaps expand the comment to explain why this is removed in the first place.
