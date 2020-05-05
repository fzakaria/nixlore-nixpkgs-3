From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 21:25:16 +0000
Message-ID: <76653.rc420415785@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc420391712@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc420391712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420415785
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -1,90 +1,71 @@
> [...]
> +  defaults =
> +    { pname
> +    , buildInputs ? []
> +    , buildInputsAgda ? []
> +    , everythingFile ? "./Everything.agda"
> +    , libraryName ? pname
> +    , libraryFile ? "${libraryName}.agda-lib"
> +    , buildPhase ? ""

Does this work for `installPhase` too?
