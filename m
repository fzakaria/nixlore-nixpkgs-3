From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sat, 30 Nov 2019 13:55:54 +0000
Message-ID: <74032.rc352286642@nixpkgs.nixlore.dev>
In-Reply-To: <74032.rc352217279@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.rc352217279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352286642
X-GitHub-Login: tfc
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

The general idea is great, but i am not sure how that should look like, yet. Also, it should maybe not be part of the driver itself but a (possibly by default included) library that can be used by users - maybe an already existing one?

However, that would best be tackled after we split up the driver into individual library parts.
