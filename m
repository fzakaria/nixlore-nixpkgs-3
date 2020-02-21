From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Fri, 21 Feb 2020 15:28:12 +0000
Message-ID: <79925.rc382643815@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc382030675@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc382030675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r382643815
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-store-gcs-proxy.nix b/nixos/tests/nix-store-gcs-proxy.nix
> @@ -0,0 +1,29 @@
> [...]
> +        address = "localhost:5555";
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    # the nix-store-gcs-proxy executable needs valid credentials to be

I guess we could add a `/_health` end-point like this: https://github.com/tweag/nix-store-gcs-proxy/pull/7 ? Ideally the _health endpoint also checks that it has access to the bucket but in this context it would be hard to emulate that.
