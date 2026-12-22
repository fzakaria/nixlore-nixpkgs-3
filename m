From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: split into t3code-cli and t3code-desktop
Date: Tue, 22 Dec 2026 17:22:44 +0000
Message-ID: <605884.rc5021136774@nixpkgs.nixlore.dev>
In-Reply-To: <605884.patch.a60a93f11da9@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev> <605884.patch.a60a93f11da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884#discussion_r5021136774
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222172244.nCaWkZu8Mo3EmwJ_mqNMYSrDZ5x5ERBefxNLZdL8lwQ@z>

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

Could we add a small smoke test for the desktop wrapper? I confirmed that `t3code-desktop.tests.browser` and `t3code-cli.tests.browser` evaluate to the same derivation. That test installs only the CLI, so it would still pass if the desktop wrapper stopped forwarding `T3CODE_BROWSER_PATH`. A check that launches the wrapper with a test executable in place of Electron and verifies the configured browser path would catch that regression.
