From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Tue, 10 Nov 2026 18:25:28 +0000
Message-ID: <585097.rc4528838489@nixpkgs.nixlore.dev>
In-Reply-To: <585097.rc4516638778@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.rc4516638778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4528838489
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110182528.RjprmEXEC9-VaRrdWx3gu0wxF6xcRYojsscTu29rwbI@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +      isc
> +    ];
> +    maintainers = with lib.maintainers; [ repparw ];
> +    mainProgram = "browse";
> +    platforms = lib.platforms.linux;

Done in b1b19b6: `platforms = lib.platforms.linux ++ lib.platforms.darwin`. The expression is architecture-independent — `stdenvNoCC`, fetched tarballs and `nodejs` (upstream requires Node >= 22.19) all work on Darwin, the install check uses GNU coreutils `timeout` declared in `nativeInstallCheckInputs` so it is on PATH on darwin as well, and GNU tar ships in the Darwin stdenv bootstrap. nixpkgs CI evaluation for `aarch64-darwin` passes on the current head. A full Darwin build has not been run locally (this machine is Linux), so that part remains for the Darwin builders to confirm.
