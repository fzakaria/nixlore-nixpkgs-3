From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Sun, 06 Dec 2026 13:17:44 +0000
Message-ID: <598119.rc4816928985@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.352c91cdc11f@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.352c91cdc11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816928985
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131744.n5I3H2JY1O-CScbJfr5s4e7PIfWDctOJ0HFDwmRE3uE@z>

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -84,6 +87,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> +  passthru.updateScript = nix-update-script {
> +    # skip -pqc pre-release tags
> +    extraArgs = [
> +      "--version-regex"
> +      "^v([0-9.]+)$"
> +    ];
> +  };

Separate this diff hunk please from the `__structuredAttrs` diff hunk.
