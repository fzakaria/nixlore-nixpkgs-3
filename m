From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 17:54:13 +0000
Message-ID: <83474.rc410380500@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r410380500
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
> @@ -1,27 +1,27 @@
>  # The certificate for the ACME service is exported as:
>  #
> -#   config.test-support.letsencrypt.caCert
> +#   config.test-support.acme.caCert

This is not true anymore since `pebble`. `pebble` generates its own CA on startup; and we download that from their internal endpoint.  This testing code is a bit messy becuase of this.
