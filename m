From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 03 Dec 2026 17:35:57 +0000
Message-ID: <595697.rc4788804792@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.f2771e222c94@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.f2771e222c94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4788804792
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203173557.NOLGOLAGMUwvswUHGNwakDURmAXod7ezXDTKndn8P7g@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  meta = {
> +    description = "Verified Rust for low-level systems code";
> +    homepage = "https://github.com/verus-lang/verus";
> +    changelog = "https://github.com/verus-lang/verus/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ anish ];
> +    platforms = with lib.platforms; linux ++ darwin;

You might want to intersect this with rustc.meta.platforms
