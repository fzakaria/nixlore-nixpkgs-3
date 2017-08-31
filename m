From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: 005 -> 010
Date: Thu, 31 Aug 2017 20:14:34 +0000
Message-ID: <28709.rc136437451@nixpkgs.nixlore.dev>
In-Reply-To: <28709.patch.a8e381c724c6@nixpkgs.nixlore.dev>
References: <28709@nixpkgs.nixlore.dev> <28709.patch.a8e381c724c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28709#discussion_r136437451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
> @@ -2,20 +2,18 @@
> [...]
> +    owner = "coredns";
>      repo = "coredns";
>      rev = "v${version}";
> -    sha256 = "11wvy3xp9in5ny6h7hp24dq6asc013vrwc6bqiky83dlzasjwkf6";
> +    sha256 = "1f8jclm01w6sc4f7y1lk5gg9bgkvlfdlwh1p8z0sj0v619s68xcj";
>    };
>  
> -  goDeps = ./deps.nix;

the build fails with:

```
go/src/github.com/coredns/coredns/core/dnsserver/config.go:8:2: cannot find package "github.com/mholt/caddy" in any of:
        /tmp/nix-build-coredns-010.drv-0/go/src/github.com/coredns/coredns/vendor/github.com/mholt/caddy (vendor tree)
        /nix/store/dq8ck03naq26sfkz5q1ls44fpva4b00f-go-1.8.3/share/go/src/github.com/mholt/caddy (from $GOROOT)
        /tmp/nix-build-coredns-010.drv-0/go/src/github.com/mholt/caddy (from $GOPATH)
        /nix/store/az356x1kp2gf6nglm479vkyyjvg5l0wx-govers-20150109-3b5f175/share/go/src/github.com/mholt/caddy
go/src/github.com/coredns/coredns/core/dnsserver/register.go:12:2: cannot find package "github.com/mholt/caddy/caddyfile" in any of:
        /tmp/nix-build-coredns-010.drv-0/go/src/github.com/coredns/coredns/vendor/github.com/mholt/caddy/caddyfile (vendor tree)
        /nix/store/dq8ck03naq26sfkz5q1ls44fpva4b00f-go-1.8.3/share/go/src/github.com/mholt/caddy/caddyfile (from $GOROOT)
        /tmp/nix-build-coredns-010.drv-0/go/src/github.com/mholt/caddy/caddyfile (from $GOPATH)
        /nix/store/az356x1kp2gf6nglm479vkyyjvg5l0wx-govers-20150109-3b5f175/share/go/src/github.com/mholt/caddy/caddyfile
go/src/github.com/coredns/coredns/core/zmiddleware.go:32:2: cannot find package "github.com/mholt/caddy/startupshutdown" in any of:
        /tmp/nix-build-coredns-010.drv-0/go/src/github.com/coredns/coredns/vendor/github.com/mholt/caddy/startupshutdown (vendor tree)
        /nix/store/dq8ck03naq26sfkz5q1ls44fpva4b00f-go-1.8.3/share/go/src/github.com/mholt/caddy/startupshutdown (from $GOROOT)
        /tmp/nix-build-coredns-010.drv-0/go/src/github.com/mholt/caddy/startupshutdown (from $GOPATH)
        /nix/store/az356x1kp2gf6nglm479vkyyjvg5l0wx-govers-20150109-3b5f175/share/go/src/github.com/mholt/caddy/startupshutdown
builder for ‘/nix/store/dq7g3hb5hszqgd1cmj4jll0fr93dpvnb-coredns-010.drv’ failed with exit code 1
```
