From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Wed, 13 May 2026 02:22:28 +0000
Message-ID: <513841.rc3231073633@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.b469a5245ae1@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.b469a5245ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3231073633
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260513022228.snB6U_l9OBI7X-ZzXsBM4KzPiSiQanh5mJKyvU0uU-A@z>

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

I believe that there's a nonfree component to FLM. There's two licenses in the repo:

- https://github.com/FastFlowLM/FastFlowLM/blob/main/LICENSE_RUNTIME.txt which refers to the source code
- https://github.com/FastFlowLM/FastFlowLM/blob/main/LICENSE_BINARY.txt which refers to bundled binaries. I believe those are found in https://github.com/FastFlowLM/FastFlowLM/tree/main/src/lib
