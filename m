From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix vscode-with-extensions with #70486
Date: Fri, 18 Oct 2019 23:56:07 +0000
Message-ID: <71264.rc336710274@nixpkgs.nixlore.dev>
In-Reply-To: <71264.rc335730114@nixpkgs.nixlore.dev>
References: <71264@nixpkgs.nixlore.dev> <71264.rc335730114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71264#discussion_r336710274
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -71,6 +71,8 @@ in
>        if system == "x86_64-darwin" then ''
>          mkdir -p "$out/Applications/${longName}.app" $out/bin
>          cp -r ./* "$out/Applications/${longName}.app"
> +
> +        # vscodium's macOS release zip dosn't rename the code exectuable properly.

I was just asking because it says `vscodium`
```suggestion
        # macOS release zip dosn't rename the code exectuable properly.
```
