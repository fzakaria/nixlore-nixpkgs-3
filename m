From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix vscode-with-extensions with #70486
Date: Thu, 24 Oct 2019 11:13:52 +0000
Message-ID: <71264.rc338515025@nixpkgs.nixlore.dev>
In-Reply-To: <71264.rc336823986@nixpkgs.nixlore.dev>
References: <71264@nixpkgs.nixlore.dev> <71264.rc336823986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71264#discussion_r338515025
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -61,15 +65,23 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
> [...]
>    meta = vscode.meta;
> -} ''
> +} (if system == "x86_64-darwin" then ''
> +  mkdir -p $out/bin/
> +  mkdir -p "$out/Applications/${longName}.app/Contents/MacOS"
> +
> +  for path in PkgInfo Frameworks Resources _CodeSignature Info.plist; do
> +    cp -r "${vscode}/Applications/${longName}.app/Contents/$path" "$out/Applications/${longName}.app/Contents/"

>[`nix-review wip` is] just saying "No diffs detected"?

If you staged your changes, you need to add `--staged` flag
