From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix vscode-with-extensions with #70486
Date: Mon, 21 Oct 2019 03:01:57 +0000
Message-ID: <71264.rc336823986@nixpkgs.nixlore.dev>
In-Reply-To: <71264.patch.75537715afe7@nixpkgs.nixlore.dev>
References: <71264@nixpkgs.nixlore.dev> <71264.patch.75537715afe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71264#discussion_r336823986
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

let's just link these paths, otherwise it would end up duplicating the package closure size
```suggestion
    ln -s "${vscode}/Applications/${longName}.app/Contents/$path" "$out/Applications/${longName}.app/Contents/"
```

btw, not blocking for this PR, can we replace this `runCommand` with `buildEnv`?
