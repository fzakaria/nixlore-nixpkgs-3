From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Thu, 20 Feb 2020 14:25:23 +0000
Message-ID: <79925.rc382030675@nixpkgs.nixlore.dev>
In-Reply-To: <79925.r361938714@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.r361938714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r382030675
X-GitHub-Login: andir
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

Then this test is basically useless? It doesn't even wait for the VM to start. It just starts it and then terminates.

cc @zimbatm Since you authored (most of?) the proxy: Is there something sensible we can actually test here? I would really like the daemon come up and respond to http requests.
