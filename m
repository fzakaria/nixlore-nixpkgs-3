From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Jan 2020 18:13:38 +0000
Message-ID: <76653.rc368676398@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.d30e2468e0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r368676398
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -1,90 +1,63 @@
> [...]
> +          agda -i ${dirOf everythingFile} ${everythingFile}
> +          runHook postBuild
> +        '';
> +
> +        installPhase = if installPhase != "" then installPhase else ''
> +          runHook preInstall
> +          mkdir -p $out
> +          cp -p --parents `find -name '*.agda' -or -name '*.agdai' -or -name '*.agda-lib'` $out

Here's an invocation of `find` that's robust against filenames containing whitespace, etc.:
```
find \( -name '*.agda' -or -name '*.agdai' -or -name '*.agda-lib' \) -exec cp -p --parents -t "$out" {} +
```
