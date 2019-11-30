From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sat, 30 Nov 2019 14:05:53 +0000
Message-ID: <74032.rc352287048@nixpkgs.nixlore.dev>
In-Reply-To: <74032.patch.8d36536c2e99@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.patch.8d36536c2e99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352287048
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/resolv.nix b/nixos/tests/resolv.nix
> @@ -0,0 +1,77 @@
> [...]
> +      result = set()
> +      for gai in socket.getaddrinfo(sys.argv[1], 0):
> +          result.add(gai[4][0])
> +
> +      print(' '.join(sorted(list(result))))
> +    '';
> +
> +    getaddrinfo = "${pkgs.python3.interpreter} ${getaddrinfo_py}";

why not use `pkgs.writers.writePython3`, then your script will also get static analysis for free.
