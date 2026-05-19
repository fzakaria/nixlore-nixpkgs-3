From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 19 May 2026 21:37:34 +0000
Message-ID: <513841.rc3269806308@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3231073633@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3231073633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3269806308
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519213734.4ElPa9GAglwPNKJTxpgf7FfKmkatBUwB-RfuhNcaj1E@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # Create symlink for xclbins that flm expects in bin/
> +    ln -sf ../share/flm/xclbins $out/bin/xclbins
> +  '';
> +
> +  meta = {
> +    description = "High-performance LLM inference engine for AMD Ryzen AI NPUs";
> +    homepage = "https://github.com/FastFlowLM/FastFlowLM";
> +    license = lib.licenses.mit;

"I'm not quite sure what NPU kernels mean in this context or how they're part of the repo or the package." - the NPU is effectively a limited FPGA embedded in the CPU, the kernels describe how that FPGA should be initialized. One could probably consider it as similar to microcode, but much lower level, and loaded at runtime.

If there's another pull for the same package I could probably close this in favor of that. Mind linking to it?
