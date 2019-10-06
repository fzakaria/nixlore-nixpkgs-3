From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Make it so that it places the .app in $out/Applications on macOS
Date: Sun, 06 Oct 2019 15:08:31 +0000
Message-ID: <70486.rc331794327@nixpkgs.nixlore.dev>
In-Reply-To: <70486.rc331759557@nixpkgs.nixlore.dev>
References: <70486@nixpkgs.nixlore.dev> <70486.rc331759557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70486#discussion_r331794327
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -69,9 +69,9 @@ in
> [...]
>      installPhase =
>        if system == "x86_64-darwin" then ''
> -        mkdir -p $out/lib/vscode $out/bin
> -        cp -r ./* $out/lib/vscode
> -        ln -s $out/lib/vscode/Contents/Resources/app/bin/${executableName} $out/bin
> +        mkdir -p "$out/Applications/${longName}.app" $out/bin
> +        cp -r ./* "$out/Applications/${longName}.app"
> +        ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/code" $out/bin/${executableName}

I see, can you add a comment? This installPhase is already completely uncommented, and if I were to notice this not using `executableName` I would for sure change that and break things.
