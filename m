From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sun, 22 Nov 2020 15:32:39 +0000
Message-ID: <85550.rc528351708@nixpkgs.nixlore.dev>
In-Reply-To: <85550.patch.5b153dde62af@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.patch.5b153dde62af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r528351708
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forked-daapd.nix b/nixos/modules/services/misc/forked-daapd.nix
> @@ -0,0 +1,149 @@
> [...]
> +      default = pkgs.forked-daapd;
> +      description = "Package to use.";
> +    };
> +
> +    home = mkOption {
> +      type = types.path;
> +      default = "/var/lib/forked-daapd";
> +      description = "The directory where forked-daapd will create files. Make sure it is writable.";

It would be helpful if the systemd execution script would check that and give an actionable error msg
