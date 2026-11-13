From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] theia-ide: init at 1.78.100
Date: Fri, 13 Nov 2026 18:59:17 +0000
Message-ID: <561191.rc4567393907@nixpkgs.nixlore.dev>
In-Reply-To: <561191.patch.ecce1d4ff009@nixpkgs.nixlore.dev>
References: <561191@nixpkgs.nixlore.dev> <561191.patch.ecce1d4ff009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561191#discussion_r4567393907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113185917.qY7Faj3mtltO56AIP577zKBxNqCAXJifowIEcKRyLNI@z>

> diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +let
> +  electron = electron_44;
> +
> +  vscodeBuiltinExtensions = stdenv.mkDerivation (finalAttrs: {
> +    pname = "vscode-builtin-extensions";
> +    version = "1.108.2";
> +    src = fetchzip {
> +      url = "https://github.com/eclipse-theia/vscode-builtin-extensions/releases/download/${finalAttrs.version}/vscode-builtin-extensions-${finalAttrs.version}.tar.gz";

The update script won't update this. For that it might be a good idea to move it into its own file next to package.nix
