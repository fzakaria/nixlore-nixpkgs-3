From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.4
Date: Fri, 18 Dec 2026 10:58:08 +0000
Message-ID: <603606.rc4976441005@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.89d2e88abaee@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.89d2e88abaee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4976441005
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218105808.US1eepwkO_L4QDpzZX3MM4iW10efQ7vrAjp2glM8D7s@z>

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

Do we need to use this version because `opencode-desktop` is incompatible with the `ghostty-bin` or `ghostty` packages provided by `nixpkgs`?
Can we just use nixpkgs's `ghostty`?
