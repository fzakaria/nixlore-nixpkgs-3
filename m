From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Wed, 12 Feb 2020 15:24:18 +0000
Message-ID: <79925.rc378321291@nixpkgs.nixlore.dev>
In-Reply-To: <79925.r357542602@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.r357542602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r378321291
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-store-gcs-proxy.nix b/nixos/tests/nix-store-gcs-proxy.nix
> @@ -0,0 +1,20 @@
> [...]
> +      something = {
> +        address = "localhost:3000";
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +  start_all()

this test isn't really helpful. It should probably at least try to see if the process

a) did not just die after starting
b) is listening on the configured port/address
c) delivers some kind of static health check response?!
