From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cht-sh: init at unstable-2018-11-02
Date: Fri, 30 Nov 2018 09:50:39 +0000
Message-ID: <51236.rc237801814@nixpkgs.nixlore.dev>
In-Reply-To: <51236.patch.9c3cb094ce16@nixpkgs.nixlore.dev>
References: <51236@nixpkgs.nixlore.dev> <51236.patch.9c3cb094ce16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51236#discussion_r237801814
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cht.sh/default.nix b/pkgs/tools/misc/cht.sh/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "9595805ac68b3c096f7c51fa024dcb97a7dfac44";
> +    sha256 = "11g8say5fksg0zg0bqrgl92rprn4lwp20g9rz1i0r38f0jy3nyrf";
> +  };
> +
> +  installPhase = ''
> +    install -m755 -D share/cht.sh.txt "$out/bin/cht.sh"
> +    wrapProgram "$out/bin/cht.sh" --prefix PATH : \
> +    "${stdenv.lib.makeBinPath [ curl rlwrap ncurses xsel ]}"

It's customary to indent the second part of a command following a backslash.

You can do:
```nix
  wrapProgram $out/bin/cht.sh --prefix PATH : \
    "${stdenv.lib.makeBinPath [ curl rlwrap ncurses xsel ]}"
```

Or:
```nix
  wrapProgram $out/bin/cht.sh \
    --prefix PATH : "${stdenv.lib.makeBinPath [ curl rlwrap ncurses xsel ]}"
```
