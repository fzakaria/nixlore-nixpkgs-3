From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:26:39 +0000
Message-ID: <602901.rc4965366855@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.b2e61ea77189@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.b2e61ea77189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4965366855
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217162639.XYMkuGNPHl9CdZlQQL1oBmroMAZwutevlO-Vq2WmWXc@z>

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

maybe `disableEchoReplies` and `restoreEchoReplies` could be replaced by using:
``` nix
boot.kernel.sysctl."net.ipv4.icmp_echo_ignore_all" = true; # or false
```
