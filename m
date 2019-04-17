From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: use absolute predetermined path instead of heuristic
Date: Wed, 17 Apr 2019 10:18:18 +0000
Message-ID: <59766.rc276172901@nixpkgs.nixlore.dev>
In-Reply-To: <59766.patch.bdb497f2d7e1@nixpkgs.nixlore.dev>
References: <59766@nixpkgs.nixlore.dev> <59766.patch.bdb497f2d7e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59766#discussion_r276172901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -108,6 +108,9 @@ in
>  
>          mkdir -p $out/share/pixmaps
>          cp $out/lib/vscode/resources/app/resources/linux/code.png $out/share/pixmaps/code.png
> +
> +        # Override the previously determined VSCODE_PATH with the one we know to be correct
> +        sed -i "/ELECTRON=/iVSCODE_PATH='$out/lib/vscode'" $out/bin/code

```suggestion
        sed -i "/ELECTRON=/iVSCODE_PATH='$out/lib/vscode'" $out/bin/code
        grep -q "VSCODE_PATH='$out/lib/vscode'" $out/bin/code # check if sed succeeded
```
