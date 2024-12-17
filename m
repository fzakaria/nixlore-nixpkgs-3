From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Tue, 17 Dec 2024 10:52:26 +0000
Message-ID: <363124.rc1888311143@nixpkgs.nixlore.dev>
In-Reply-To: <363124.patch.c4bd2b347334@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.patch.c4bd2b347334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1888311143
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20241217105226._rDg4qXngh6sqkfAtsTZCgWD6xXAdA-AOTFiVNxjiY8@z>

> diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  name = "qqsp";
> +  version = "1.9";
> +  src = fetchFromGitHub {
> +    owner = "Sonnix1";
> +    repo = "Qqsp";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
