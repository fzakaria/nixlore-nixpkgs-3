From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 11:18:20 +0000
Message-ID: <603606.rc4976654503@nixpkgs.nixlore.dev>
In-Reply-To: <603606.rc4976441005@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.rc4976441005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4976654503
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218111820.VUt5d7wWvz-V7Tonga3O8r3GK7wLxXndVFBW9qS9Fgk@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,354 @@
> [...]
> +  # They are duplicated here because the upstream source is fetched as a fixed-output derivation.
> +  ghosttyVersion = "1.4.0-main+83fb956";
> +  aroccGithub = "git+https://github.com/Vexu/arocc#d0c8c4d9c55daa7ef6e40cf0f630a5b5e900989b";
>  
> -  __structuredAttrs = true;
> -  strictDeps = true;
> +  ghosttyVtTarball = fetchurl {
> +    url = "https://tip.files.ghostty.org/83fb95624b0439ee660c2679b43b38c8b63769cd/libghostty-vt-source.tar.gz";

For Ghostty VT, nixpkgs's libghostty-vt is still 1.0.2 while opencode requires 1.4.0, and the ghostty package strips the static lib/headers, so I kept the pinned upstream source for now.
