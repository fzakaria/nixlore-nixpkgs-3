From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Thu, 12 Mar 2020 18:52:16 +0000
Message-ID: <80931.rc391825723@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc391786304@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc391786304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391825723
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,61 @@
> [...]
> +          bind = ":5353 -no-rule -group example";
> +          cache-size = 4096;
> +          server-tls = [ "8.8.8.8:853" " 1.1.1.1:853" ];
> +          server-https = "https://cloudflare-dns.com/dns-query -exclude-default-group";
> +          prefetch-domain = true;
> +          speed-check-mode = "ping,tcp:80";
> +        };
> +      '';

This wouldn't render correctly in the manual
