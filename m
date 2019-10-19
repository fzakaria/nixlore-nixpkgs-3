From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix vscode-with-extensions with #70486
Date: Sat, 19 Oct 2019 19:35:04 +0000
Message-ID: <71264.rc336750938@nixpkgs.nixlore.dev>
In-Reply-To: <71264.rc335730114@nixpkgs.nixlore.dev>
References: <71264@nixpkgs.nixlore.dev> <71264.rc335730114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71264#discussion_r336750938
X-GitHub-Login: AmandaCameron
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

The rename only applies to vscodium, and only for the macOS release zip. The vscode package doesn't need the rename, nor does the linux package of vscodium, so I felt it better to err on the side of verbosity.
