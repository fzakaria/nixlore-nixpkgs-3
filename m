From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 11:01:17 +0000
Message-ID: <603606.rc4976478712@nixpkgs.nixlore.dev>
In-Reply-To: <603606.rc4976441005@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.rc4976441005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4976478712
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218110117.0Pj2MewFyX2xZu02c8lt0Fq3UQ7MwjGW0KuZJAzfUcY@z>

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

I’ve taken a look at the upstream Nix code, and it turns out these aren't issues you introduced—the upstream code itself just wasn’t perfectly written to begin with. I have no further questions.
