From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:04:11 +0000
Message-ID: <602901.rc4971010108@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965366855@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965366855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971010108
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218000411.F5X4O3dd2o9aRn9YKFTQReyF-x0PPTg-qBDTo1nBQQw@z>

> diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
> @@ -1,151 +1,248 @@
> [...]
> +      "~@resources"
> +    ];
> +    UMask = "0077";
> +  };
> +
> +  echoIgnoreState = "/run/hans-icmp-echo-ignore-all";
> +
> +  disableEchoReplies = pkgs.writeShellScript "hans-disable-echo-replies" ''

Replaced by:

```nix
    boot.kernel.sysctl = lib.optionalAttrs cfg.server.respondToPings {
      "net.ipv4.icmp_echo_ignore_all" = 1;
    };
```
