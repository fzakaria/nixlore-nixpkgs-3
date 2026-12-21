From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 21 Dec 2026 04:16:37 +0000
Message-ID: <598263.rc4996912285@nixpkgs.nixlore.dev>
In-Reply-To: <598263.patch.0e25cf14a849@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev> <598263.patch.0e25cf14a849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#discussion_r4996912285
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221041637.Ry5GiwiJuOglikJsHcNFlXUgnqip6Fnnjo6ngMW1Pv4@z>

> diff --git a/pkgs/by-name/fi/fido2-manage/package.nix b/pkgs/by-name/fi/fido2-manage/package.nix
> @@ -2,137 +2,230 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 token2-piv-gui/src-tauri/icons/icon.png \
> +      $out/share/icons/hicolor/256x256/apps/token2-key-manager.png
>    '';
> -
>    meta = {
> -    description = "Manage FIDO2.1 devices over USB or NFC, including Passkeys";
> +    description = "An open-source FIDO2 key management tool (additionally with a GUI and OTP and PIV features) under different platforms";

```suggestion
    description = "Open-source FIDO2 key management tool (additionally with a GUI and OTP and PIV features) under different platforms";
```
`meta.description` must:
https://github.com/NixOS/nixpkgs/blob/d5d36b20d6eea24ca4d93d86806a558d85e2b4e2/pkgs/README.md?plain=1#L502
