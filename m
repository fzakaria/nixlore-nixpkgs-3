From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] t3code: split into t3code-cli and t3code-desktop
Date: Sat, 26 Dec 2026 01:55:41 +0000
Message-ID: <605884.rc5058252367@nixpkgs.nixlore.dev>
In-Reply-To: <605884.rc5021136774@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev> <605884.rc5021136774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884#discussion_r5058252367
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226015541.JIy1dZUtB-ta9cz6Dk4EZmnCzDKaJt3Qvv1PXyGFlCQ@z>

> diff --git a/pkgs/by-name/t3/t3code-desktop/package.nix b/pkgs/by-name/t3/t3code-desktop/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --set-default T3CODE_DESKTOP_LAUNCHER_PATH "$out/bin/t3code-desktop"
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    ln -sfn "$out/bin/t3code-desktop" "$out/Applications/${appName}.app/Contents/MacOS/${appName}"
> +  '';
> +
> +  passthru =
> +    removeAttrs cli.passthru [

good catch, added a smoke test using Electron's Node mode to check both the browser and launcher paths
