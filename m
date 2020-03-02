From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Mon, 02 Mar 2020 14:55:24 +0000
Message-ID: <79925.rc386440404@nixpkgs.nixlore.dev>
In-Reply-To: <79925.r367260881@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.r367260881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r386440404
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-store-gcs-proxy.nix b/nixos/tests/nix-store-gcs-proxy.nix
> @@ -0,0 +1,23 @@
> [...]
> +      bar = {
> +        address = "localhost:5555";
> +      };
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()

As explained previous this test doesn't do anything sensible. It should be removed if we aren't going to improve it.

What happens here is (roughly in order of execution):
- the NixOS VM test system is built
- the test driver loads up
- it starts executing the test script
  - `start_all` causes the VM to boot
  - the test driver terminates since all commands have been executed.
- test finishes.

The termination happens before the VM even entered the init stage1 and is killed instantly.
