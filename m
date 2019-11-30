From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sat, 30 Nov 2019 17:30:44 +0000
Message-ID: <74032.rc352295425@nixpkgs.nixlore.dev>
In-Reply-To: <74032.rc352217279@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.rc352217279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r352295425
X-GitHub-Login: ckauhaus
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

Let's have it 3 times in individual tests and then extract it into a lib.
