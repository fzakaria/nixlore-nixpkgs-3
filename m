From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lact: fix declarative settings
Date: Sat, 26 Dec 2026 18:02:58 +0000
Message-ID: <606606.rc5062044080@nixpkgs.nixlore.dev>
In-Reply-To: <606606.patch.b91bcf63e325@nixpkgs.nixlore.dev>
References: <606606@nixpkgs.nixlore.dev> <606606.patch.b91bcf63e325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606606#discussion_r5062044080
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226180258.-2qYHLM062x7bpBOmrioJiUins1tyM6FGZBlUDu52Gc@z>

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -7,7 +7,18 @@
> [...]
> +      admin_group = "wheel";
> +      log_level = "info";
> +    };
> +  };
> +  settings = lib.recursiveUpdate defaultSettings cfg.settings;
> +  # Inspired by https://github.com/Atemu/nixos-config/blob/287eae40b569b229eebea8b89aea21030560eb64/modules/lact/module.nix#L11-L21
> +  configFile = pkgs.runCommand "lact-config.yaml" { nativeBuildInputs = [ pkgs.yj ]; } ''
> +    yj -jy -k < ${(pkgs.formats.json { }).generate "lact-config.json" settings} > $out

JSON is a valid YAML, well well.
