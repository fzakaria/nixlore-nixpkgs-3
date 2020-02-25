From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Tue, 25 Feb 2020 18:04:47 +0000
Message-ID: <79925.rc384033311@nixpkgs.nixlore.dev>
In-Reply-To: <79925.rc382030675@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.rc382030675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r384033311
X-GitHub-Login: Mic92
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

It could be emulated using something like that https://github.com/fsouza/fake-gcs-server.
For the time being this might be too complicated...
