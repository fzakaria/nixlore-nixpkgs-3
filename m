From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 17:56:07 +0000
Message-ID: <83474.rc410381491@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc410380500@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc410380500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r410381491
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
> @@ -1,27 +1,27 @@
>  # The certificate for the ACME service is exported as:
>  #
> -#   config.test-support.letsencrypt.caCert
> +#   config.test-support.acme.caCert

My understanding is that this is the CA that issues the static TLS certificate that is used to authenticate access to `https://acme.test/` itself, rather than the CA that Pebble uses to issue ACME certificates. Hope this makes sense... the distinction confused me at first too.
