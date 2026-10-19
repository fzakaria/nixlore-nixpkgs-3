From: "wangl-cc" <wangl-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 10:23:56 +0000
Message-ID: <575756.rc4312710039@nixpkgs.nixlore.dev>
In-Reply-To: <575756.rc4310046560@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.rc4310046560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4312710039
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019102356.beA_UWhQW-u0F_ZYHlv_Q9djZ1dP2yzy6quWc0PDFHg@z>

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
> @@ -57,19 +68,60 @@ stdenv.mkDerivation (finalAttrs: {
> 
>    cmakeBuildType = "None";
> 
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  nativeInstallCheckInputs = [ python3 ];
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    python3 - <<'PYTHON'

Removed!
