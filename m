From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Sun, 16 Feb 2020 14:02:06 +0000
Message-ID: <79925.rc379905601@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc378321291@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc378321291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r379905601
X-GitHub-Login: mrkkrp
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

I'm afraid it's hard to make the test helpful unless there is a way to fake GCP credentials. The `nix-store-gcs-proxy` executable fails if valid credentials are not provided. cc @zimbatm
