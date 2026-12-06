From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Sun, 06 Dec 2026 13:12:57 +0000
Message-ID: <598119.rc4816911526@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.0a2b48935123@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.0a2b48935123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816911526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131257.61B12i3OGTQeVr7xD7Af0U1suk0au1FiaNTFR7sVuEA@z>

> diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
> @@ -56,10 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    versionCheckProgramArg = "version";
>  
>    passthru.updateScript = nix-update-script {
> -    # Skip "post quantum releases", see:
> -    # - https://github.com/NixOS/nixpkgs/pull/589823
> -    # - https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/605
> -    # - https://sequoia-pgp.org/blog/2025/11/15/202511-post-quantum-cryptography/
> +    # skip -pqc pre-release tags

Why?
