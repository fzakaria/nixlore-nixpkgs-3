From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: init at 4.0.1
Date: Sun, 18 Sep 2016 10:58:19 +0000
Message-ID: <18718.rc79303251@nixpkgs.nixlore.dev>
In-Reply-To: <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
References: <18718@nixpkgs.nixlore.dev> <18718.patch.b0a1c0b343a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18718#discussion_r79303251
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
> @@ -0,0 +1,65 @@
> [...]
> +          relative to the chroot.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf config.services.powerdns.enable {
> +    systemd.services.powerdns = {

Upstream service is called `pdns`
