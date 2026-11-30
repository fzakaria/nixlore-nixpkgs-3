From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 30 Nov 2026 06:58:50 +0000
Message-ID: <566470.rc4735876319@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4726521687@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4726521687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4735876319
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065850.sS4uGo1J3Chhn8XCKEPCPMRBecArGX2mLXjA9TgWIfg@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,99 @@
> [...]
> +      }
> +      (lib.mkIf (cfg.user == "t3code") {
> +        isNormalUser = true;
> +        description = "T3 Code user";
> +      })
> +    ];
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];

from source, electron ships chromium for webview

nixpkgs, `pkgs/by-name/t3/t3code/[unwrapped.nix](https://github.com/home/jsg/.t3/scratch/2026-11-30-look-in-the-nixpkgs-and-fcc90ed1/pkgs/by-name/t3/t3code/unwrapped.nix)` on master:

- L4 / L33: `electron = electron_44;`
- L177–179: `makeWrapper ${lib.getExe electron} "$out"/bin/t3code-desktop --add-flags "$out"/libexec/t3code/apps/desktop`

t3code v0.1.8:

- `apps/desktop/src/window/DesktopWindow.ts:422`: `webviewTag: true` on the main window.
- `apps/web/src/browser/HostedBrowserWebview.tsx:336`: the preview is an Electron `<webview>`, so it uses Electron's built-in Chromium.

**2. Server (`t3 serve`, what the module runs): t3code downloads it at runtime**

- `apps/server/src/preview/PreviewBrowser.ts:27`: pins `VERSION = "157.0.8103.38"`.
- `PreviewBrowser.ts:88`: downloads `https://storage.googleapis.com/chrome-for-testing-public/${VERSION}/${chrome}/chrome-headless-shell-${chrome}.zip`.
- `PreviewBrowser.ts:174-186`: installs it to `<baseDir>/tools/chrome-headless-shell/<platform>/<version>/chrome-headless-shell`, which is `~/.t3/tools/...` for the service user.
- `apps/server/src/preview/ServerBrowserContexts.ts:126-128, 209-214`: Playwright `chromium.launch` / `launchPersistentContext({ executablePath })` with that binary.
- `apps/web/src/browser/[previewRuntime.ts](https://github.com/home/jsg/.t3/scratch/2026-11-30-look-in-the-nixpkgs-and-fcc90ed1/apps/web/src/browser/previewRuntime.ts)`: picks `"server"` unless it is running inside Electron. A plain browser tab pointed at the module's port therefore gets the server's headless Chrome.
