From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sun, 10 Mar 2019 04:09:01 +0000
Message-ID: <56719.rc264022839@nixpkgs.nixlore.dev>
In-Reply-To: <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264022839
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,131 @@
> [...]
> +      };
> +      groups.miniflux = {
> +        name = cfg.group;
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "D '/run/miniflux' 700 ${cfg.user} ${cfg.group} 0"

Unless you have special reason not to in this case you should use `RuntimeDirectory = "miniflux";` and `RuntimeDirectoryMode = "0700";` instead.
