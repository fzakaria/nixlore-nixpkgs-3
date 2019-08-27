From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Tue, 27 Aug 2019 22:27:17 +0000
Message-ID: <64738.rc318323116@nixpkgs.nixlore.dev>
In-Reply-To: <64738.rc318262216@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.rc318262216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318323116
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = [ go-bindata ];
> +  buildPhase = ''
> +    make magneticow magneticod
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    make test

There is a difference, but I'm not sure why:

with `make test`
```
running tests
go test ./...
ok      github.com/boramalper/magnetico/cmd/magneticod  0.004s
ok      github.com/boramalper/magnetico/cmd/magneticod/bittorrent/metadata      0.004s
?       github.com/boramalper/magnetico/cmd/magneticod/dht      [no test files]
ok      github.com/boramalper/magnetico/cmd/magneticod/dht/mainline     0.005s
ok      github.com/boramalper/magnetico/cmd/magneticow  0.006s
ok      github.com/boramalper/magnetico/pkg/persistence 0.005s
?       github.com/boramalper/magnetico/pkg/util        [no test files]
```

with default `checkPhase`:
```
running tests
/nix/store/356zngkmiyiwq6ncnvgs9s32ps8mfml0-stdenv-linux/setup: line 1321: getGoDirs: command not found
```
