From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 19 Oct 2026 16:22:37 +0000
Message-ID: <525946.rc4316202322@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.2976a29215a2@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.2976a29215a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4316202322
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019162237.k_P9WXARBPPq9OO0S78LPO2eRHWx8kaMoMYd0q1X1n8@z>

> diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
> @@ -11,7 +9,31 @@
> [...]
> +      {
> +        nativeBuildInputs = [
> +          pkgs.minica
> +          pkgs.openssl
> +        ];
> +      }
> +      ''
> +        minica --ca-cert ca.pem --ca-key ca-key.pem \

There are test certs in `nixos/tests/common/acme/server/snakeoil-certs.nix`. If you use them, you can get rid of this whole derivation and just do the pem -> p12 conversion in the preStart section where it's used.
