From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Fri, 20 Apr 2018 16:44:32 +0000
Message-ID: <38667.rc183108116@nixpkgs.nixlore.dev>
In-Reply-To: <38667.rc183105791@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev> <38667.rc183105791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#discussion_r183108116
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,198 @@
> [...]
> +          Ordered list composed of one or more transport protocols.
> +          Strict mode should only use GETDNS_TRANSPORT_TLS.
> +          Other options are GETDNS_TRANSPORT_UDP and GETDNS_TRANSPORT_TCP.
> +        '';
> +      };
> +
> +      authenticationMode = mkOption {
> +        default = "GETDNS_AUTHENTICATION_REQUIRED";

And if you don't want to make it a boolean, it can be an enum like above instead.
