From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Thu, 21 May 2026 12:18:14 +0000
Message-ID: <513841.rc3281063220@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3231073633@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3231073633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3281063220
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260521121814.6AxcDGZYU1HnuEzL6_pXbbj5jLB_2s57kVVh2mIt4Xw@z>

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

> Note that the binaries aren't compiled code, it's hardware circuit definitions.

It's not, still software. No real FPGAs there. Also the point is they are proprietary.
