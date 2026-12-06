From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:15:00 +0000
Message-ID: <598119.rc4816918833@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.82d0a664eea6@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.82d0a664eea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816918833
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131500.WMoWdHWlYI03kr4IJ2FS-mlDmwCT-TbWUtYgT0LHh4Q@z>

> diff --git a/pkgs/by-name/se/sequoia-sqv/package.nix b/pkgs/by-name/se/sequoia-sqv/package.nix
> @@ -15,12 +16,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    src = fetchFromGitLab {
>      owner = "sequoia-pgp";
>      repo = "sequoia-sqv";
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";

Would have been nice to split changes from this commit a bit.. 1. `rev -> tag`, 2. `__structuredAttrs`. 3. `versionCheckHook`.
