From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Wed, 09 Dec 2026 01:37:56 +0000
Message-ID: <513841.rc4850376668@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708095624@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708095624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4850376668
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209013756.zUJc3aA-giMAonueAl4CXtn9yllrj363BzOIOTjlNmc@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +      unfree
> +    ];
> +    maintainers = with lib.maintainers; [ JohnMolotov ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "flm";
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryNativeCode

Done, `binaryFirmware` is listed for the NPU kernels (`share/flm/xclbins/*/*.xclbin`). The prebuilt model engines (`lib/*.so`) still need `binaryNativeCode`, as they are native x86_64 libraries.
