From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Symlink backwards-compabible `vscodium` executable
Date: Sun, 23 Jun 2019 12:42:22 +0000
Message-ID: <63522.rc296479523@nixpkgs.nixlore.dev>
In-Reply-To: <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
References: <63522@nixpkgs.nixlore.dev> <63522.patch.693480a64d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63522#discussion_r296479523
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -69,6 +70,8 @@ in
>  
>      installPhase =
>        if system == "x86_64-darwin" then ''
> +        runHook preInstall
> +
>          mkdir -p $out/lib/vscode $out/bin
>          cp -r ./* $out/lib/vscode
>          ln -s $out/lib/vscode/Contents/Resources/app/bin/${executableName} $out/bin

```suggestion
        ln -s $out/lib/vscode/Contents/Resources/app/bin/${executableName} $out/bin
        
        runHook postInstall
```
