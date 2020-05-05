From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 05 May 2020 20:40:04 +0000
Message-ID: <76653.rc420391964@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r420391964
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -1,90 +1,71 @@
> [...]
> +      agdaWithArgs = withPackages buildInputsAgda;
> +    in
> +      {
> +        inherit libraryName libraryFile;
> +
> +        buildInputs = buildInputs ++ [ agdaWithArgs ];
> +
> +        buildPhase = if buildPhase != "" then buildPhase else ''

```suggestion
        buildPhase = if buildPhase != null then buildPhase else ''
```
