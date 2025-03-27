From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Thu, 27 Mar 2025 17:24:34 +0000
Message-ID: <67576.rc2017229421@nixpkgs.nixlore.dev>
In-Reply-To: <67576.rc2000744673@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev> <67576.rc2000744673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#discussion_r2017229421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -135,84 +173,144 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    export HOME="$TMPDIR"
> +    export XDG_DATA_DIRS="${glib.getSchemaDataDirPath gtk3}:${adwaita-icon-theme}/share:$XDG_DATA_DIRS"
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    meson test --timeout-multiplier 4 --print-errorlogs

Thanks, removed the `checkPhase`, this change predated `dontAddTimeoutMultiplier` and `mesonCheckFlags`.
