From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wang-fonts: init at 1.3.0
Date: Fri, 11 Dec 2026 21:20:09 +0000
Message-ID: <600243.rc4894065611@nixpkgs.nixlore.dev>
In-Reply-To: <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
References: <600243@nixpkgs.nixlore.dev> <600243.patch.eeec4cba08be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600243#discussion_r4894065611
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211212009.f9FLQee6p_hXR7DgfzEy5arg3s3snMxYr3xZvk8g8GY@z>

> diff --git a/pkgs/by-name/wa/wang-fonts/package.nix b/pkgs/by-name/wa/wang-fonts/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  strictDeps = true;
> +
> +  outputs = [
> +    "out"
> +  ];
> +
> +  src = fetchurl {
> +    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/wangfonts/wangfonts-${version}.tar.gz";

following
```suggestion
    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/wangfonts/wangfonts-${finalAttrs.version}.tar.gz";
```
