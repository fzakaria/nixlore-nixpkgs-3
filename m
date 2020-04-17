From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 18:13:46 +0000
Message-ID: <83474.rc410390675@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc410380500@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc410380500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r410390675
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

Okay, we can't use the upstream certificates because they're only valid for `pebble` and `localhost`. We could reuse their CA since they include the private key and just issue our own certificates for the API, but at that point the simplification is marginal and I'm going to say it's out of scope for this PR.
