From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Fri, 20 Apr 2018 16:35:02 +0000
Message-ID: <38667.rc183105791@nixpkgs.nixlore.dev>
In-Reply-To: <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev> <38667.patch.16fbe8a0d24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#discussion_r183105791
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

You could change this to a boolean option `authenticationRequired` when there's only the values required/none. But only if you're sure that other options won't be added in the future (i suspect that won't be the case).
