From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:01:22 +0000
Message-ID: <565378.rc4115617486@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.331bc513b24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115617486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140122.jHXk0WcCo4bculac29XvWLYjrmJbOHpAyc7xA_3d2M8@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  # CPU-runnable tests only; the GPU variants are validated on real hardware.
> +  doCheck = backend == "cpu";
> +  checkPhase = ''
> +    runHook preCheck
> +    local flagsArray=()
> +    concatTo flagsArray makeFlags
> +    make "''${flagsArray[@]}" tests/test_layer_pack tests/test_gpu_args q4k-dot-test mxfp4-dot-test

What is this? Can we do this with the standard phase and in postCheck?
