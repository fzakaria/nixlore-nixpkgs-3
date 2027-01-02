From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blood: init at 0.0.30
Date: Sat, 02 Jan 2027 14:15:21 +0000
Message-ID: <610538.rc5122750648@nixpkgs.nixlore.dev>
In-Reply-To: <610538.patch.0d88c6351a94@nixpkgs.nixlore.dev>
References: <610538@nixpkgs.nixlore.dev> <610538.patch.0d88c6351a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610538#discussion_r5122750648
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102141521.OVEaVKpeis-fUQak25BzXIKwljIgblTseur10m5zIss@z>

> diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    description = "Systems programming language with incremental checks, effects and ownership";
> +    longDescription = ''
> +      Blood is a pre-alpha systems programming language that compiles to
> +      native code and WebAssembly. On x86-64 Linux it needs an Intel Haswell
> +      or AMD Zen CPU or newer (x86-64-v3). On ARM Darwin `aarch64-darwin`, MacOS 15.0 or newer.
> +    '';
> +    homepage = "https://github.com/anomalyco/blood";
> +    changelog = "https://github.com/anomalyco/blood/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/anomalyco/blood/releases/tag/${finalAttrs.src.tag}";
```
through this, you'll have less string interpolation
