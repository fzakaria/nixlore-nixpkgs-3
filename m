From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Fri, 29 Nov 2019 17:53:45 +0000
Message-ID: <74032.rc352217279@nixpkgs.nixlore.dev>
In-Reply-To: <74032.patch.8d36536c2e99@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.patch.8d36536c2e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352217279
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/resolv.nix b/nixos/tests/resolv.nix
> @@ -0,0 +1,77 @@
> [...]
> +      print(' '.join(sorted(list(result))))
> +    '';
> +
> +    getaddrinfo = "${pkgs.python3.interpreter} ${getaddrinfo_py}";
> +
> +  in
> +  ''
> +    def compare(test, should, is_):

This seems to be a pretty generic tooling, which we might want to make available in the whole test driver, instead of just here. I'd probably leave it out of scope for this PR, though.

@tfc, WDYT?
