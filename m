From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 19 May 2026 16:12:21 +0000
Message-ID: <513841.rc3267805552@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3231073633@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3231073633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3267805552
X-GitHub-Login: dotboris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519161221.IOJw784JRAYbb0nbqiqAiQhEWcXCIwLewrHphIDJu_Q@z>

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

I'm not quite sure honestly. I pointed this out because I saw another PR for this same package mark it as nonfree which lead me to discover the licenses. I'm not quite sure what NPU kernels mean in this context or how they're part of the repo or the package.

My naive understand is that if this package includes or distributes these non-free kernels, then it should be marked as non-free.

From the other packages, I saw that they added two license to the package so you could add both mit and unfree.
