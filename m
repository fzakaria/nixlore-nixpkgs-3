From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 02:14:22 +0000
Message-ID: <513841.rc3524175099@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3231073633@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3231073633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524175099
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705021422.v_CfeWi4wlflfzHygkxZuUyZ2jXfWnlgEfyAEwRbpR4@z>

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

@Aleksanaa I mean, I don't see much difference between a NPU and a SOC FPGA outside of marketing, but I'll assume you know what you're talking about. I've aligned my meta with your own.
