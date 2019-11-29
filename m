From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Fri, 29 Nov 2019 17:52:25 +0000
Message-ID: <74032.rc352217035@nixpkgs.nixlore.dev>
In-Reply-To: <74032.patch.8d36536c2e99@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.patch.8d36536c2e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352217035
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/resolv.nix b/nixos/tests/resolv.nix
> @@ -0,0 +1,77 @@
> [...]
> +      192.0.2.2 host-dual.example.net
> +      2001:db8::2:1 host-dual.example.net
> +      2001:db8::2:2 host-dual.example.net
> +    '';
> +  };
> +
> +  testScript = let
> +    getaddrinfo_py = pkgs.writeScript "getaddrinfo.py" ''

I'm not sure if we need our own `getaddrinfo_py` script here - Couldn't we just run `getent ahosts $hostname` in the `testScript`?
