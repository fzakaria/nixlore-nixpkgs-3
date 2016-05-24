From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Tue, 24 May 2016 19:34:41 +0000
Message-ID: <15674.c221378606@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221378606
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A "nix-build -A goPackages.syncthing" was throwing me all kinds of build errors, e.g. "undefined: xdr.Marshaller".

This happens to me, too.

The syncthing012 package also fails to build, as below. Any advice?

```
$ nix-build -A syncthing012 nixpkgs/default.nix 
these derivations will be built:
  /nix/store/iix2sx7ah88yjkr2mm0ndh11vsw2bv2k-go1.5-syncthing-0.12.25.drv
building path(s) ‘/nix/store/b2gbmyi61fyk9y4k2s4nng9lfmqvx437-go1.5-syncthing-0.12.25-bin’, ‘/nix/store/lc2g10hdf9rxyarjq9ycvm9w9917nh3w-go1.5-syncthing-0.12.25’
unpacking sources
unpacking source archive /nix/store/pppgz2sw84akwzj63fqfn5g7l1x0kivi-syncthing-v0.12.25-src
source root is syncthing-v0.12.25-src
patching sources
configuring
grep: Invalid range end
building
Renaming code.google.com/p/snappy-go/snappy to github.com/golang/snappy
Renaming github.com/bugsnag/osext to github.com/kardianos/osext
Renaming bitbucket.org/kardianos/osext to github.com/kardianos/osext
Renaming code.google.com/p/go.crypto to golang.org/x/crypto
Renaming github.com/golang/crypto to golang.org/x/crypto
Renaming code.google.com/p/go.net to golang.org/x/net
Renaming github.com/hashicorp/go.net to golang.org/x/net
Renaming github.com/golang/net to golang.org/x/net
Renaming github.com/golang/text to golang.org/x/text
can't load package: package github.com/syncthing/syncthing: no buildable Go source files in /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/syncthing/syncthing
github.com/syncthing/syncthing/lib/logger
github.com/syncthing/syncthing/lib/dialer
github.com/syncthing/syncthing/lib/sync
github.com/syncthing/syncthing/lib/osutil
github.com/syncthing/syncthing/lib/symlinks
github.com/syncthing/syncthing/cmd/stcompdirs
github.com/syncthing/syncthing/cmd/stevents
go/src/github.com/syncthing/syncthing/lib/scanner/walk.go:19:2: cannot find package "github.com/rcrowley/go-metrics" in any of:
        /nix/store/b7373bfmsvkjkd7z953ygq6gq9x53kkl-go-1.5.3/share/go/src/github.com/rcrowley/go-metrics (from $GOROOT)
        /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/rcrowley/go-metrics (from $GOPATH)
        /nix/store/39nw79qp1dd9rcnxc799iamg0abh4vgl-go1.5-go-lz4-74ddf82/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/li1x7n5bc22ixp5r5pxacb59022amsfw-go1.5-du-2015-08-05/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vw9wbig5gc5112ykzp419l92nyb1xr6r-go1.5-luhn-2015-01-13/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/6xnny2bi0c15bwvfxgn2qv13rx6z5fnm-go1.5-xdr-2015-04-08/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/ppm1f4ydchnjb41k1xgxz0sjykvg35xw-go1.5-snappy-2015-07-21/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vnm92gx6gljqadb0al5cd758i8skik5s-go1.5-ratelimit-2015-06-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qhacypb046j7byidasifg2pw26w95cf-go1.5-osext-29ae4ff/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/20858bwpazwqnc68rm4p5x9vh2n13q36-go1.5-goleveldb-2015-08-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/v5kr9v1dyhwk349z07ipp4przqzg3v9c-go1.5-ginkgo-5ed93e4/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/qalfp24v5x4bf32wqh5ia7d4r0hlac76-go1.5-gomega-8adf9e1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qfcangaz55s8xzvdahwppv0jx3vvy96-go1.5-suture-1.0.1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/1h4xp9ms82h85bhxp1grxxkkm6sdy8qs-go1.5-qart-ccb109c/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/23fzqsqv90ac67kg98g9m6cfr43yfpr4-go1.5-crypto-2015-08-29/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/8xc5qw2zb18b8y6labn0b98lsrvnbk95-go1.5-net-2015-11-04/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/wfx69xmh8q9pn6wynk6pc6jlsfx958x4-go1.5-text-2015-08-27/share/go/src/github.com/rcrowley/go-metrics
github.com/syncthing/syncthing/lib/events
github.com/syncthing/syncthing/lib/protocol
github.com/syncthing/syncthing/lib/config
github.com/syncthing/syncthing/lib/beacon
github.com/syncthing/syncthing/lib/discover
github.com/syncthing/syncthing/cmd/stfinddevice
github.com/syncthing/syncthing/lib/db
github.com/syncthing/syncthing/cmd/stindex
github.com/syncthing/syncthing/lib/signature
github.com/syncthing/syncthing/lib/upgrade
github.com/syncthing/syncthing/cmd/stsigtool
github.com/syncthing/syncthing/cmd/stwatchfile
go/src/github.com/syncthing/syncthing/cmd/syncthing/gui.go:28:2: cannot find package "github.com/rcrowley/go-metrics" in any of:
        /nix/store/b7373bfmsvkjkd7z953ygq6gq9x53kkl-go-1.5.3/share/go/src/github.com/rcrowley/go-metrics (from $GOROOT)
        /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/rcrowley/go-metrics (from $GOPATH)
        /nix/store/39nw79qp1dd9rcnxc799iamg0abh4vgl-go1.5-go-lz4-74ddf82/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/li1x7n5bc22ixp5r5pxacb59022amsfw-go1.5-du-2015-08-05/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vw9wbig5gc5112ykzp419l92nyb1xr6r-go1.5-luhn-2015-01-13/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/6xnny2bi0c15bwvfxgn2qv13rx6z5fnm-go1.5-xdr-2015-04-08/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/ppm1f4ydchnjb41k1xgxz0sjykvg35xw-go1.5-snappy-2015-07-21/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vnm92gx6gljqadb0al5cd758i8skik5s-go1.5-ratelimit-2015-06-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qhacypb046j7byidasifg2pw26w95cf-go1.5-osext-29ae4ff/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/20858bwpazwqnc68rm4p5x9vh2n13q36-go1.5-goleveldb-2015-08-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/v5kr9v1dyhwk349z07ipp4przqzg3v9c-go1.5-ginkgo-5ed93e4/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/qalfp24v5x4bf32wqh5ia7d4r0hlac76-go1.5-gomega-8adf9e1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qfcangaz55s8xzvdahwppv0jx3vvy96-go1.5-suture-1.0.1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/1h4xp9ms82h85bhxp1grxxkkm6sdy8qs-go1.5-qart-ccb109c/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/23fzqsqv90ac67kg98g9m6cfr43yfpr4-go1.5-crypto-2015-08-29/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/8xc5qw2zb18b8y6labn0b98lsrvnbk95-go1.5-net-2015-11-04/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/wfx69xmh8q9pn6wynk6pc6jlsfx958x4-go1.5-text-2015-08-27/share/go/src/github.com/rcrowley/go-metrics
can't load package: package github.com/syncthing/syncthing/cmd/todos: no buildable Go source files in /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/syncthing/syncthing/cmd/todos
github.com/syncthing/syncthing/lib/auto
go/src/github.com/syncthing/syncthing/lib/scanner/walk.go:19:2: cannot find package "github.com/rcrowley/go-metrics" in any of:
        /nix/store/b7373bfmsvkjkd7z953ygq6gq9x53kkl-go-1.5.3/share/go/src/github.com/rcrowley/go-metrics (from $GOROOT)
        /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/rcrowley/go-metrics (from $GOPATH)
        /nix/store/39nw79qp1dd9rcnxc799iamg0abh4vgl-go1.5-go-lz4-74ddf82/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/li1x7n5bc22ixp5r5pxacb59022amsfw-go1.5-du-2015-08-05/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vw9wbig5gc5112ykzp419l92nyb1xr6r-go1.5-luhn-2015-01-13/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/6xnny2bi0c15bwvfxgn2qv13rx6z5fnm-go1.5-xdr-2015-04-08/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/ppm1f4ydchnjb41k1xgxz0sjykvg35xw-go1.5-snappy-2015-07-21/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vnm92gx6gljqadb0al5cd758i8skik5s-go1.5-ratelimit-2015-06-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qhacypb046j7byidasifg2pw26w95cf-go1.5-osext-29ae4ff/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/20858bwpazwqnc68rm4p5x9vh2n13q36-go1.5-goleveldb-2015-08-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/v5kr9v1dyhwk349z07ipp4przqzg3v9c-go1.5-ginkgo-5ed93e4/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/qalfp24v5x4bf32wqh5ia7d4r0hlac76-go1.5-gomega-8adf9e1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qfcangaz55s8xzvdahwppv0jx3vvy96-go1.5-suture-1.0.1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/1h4xp9ms82h85bhxp1grxxkkm6sdy8qs-go1.5-qart-ccb109c/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/23fzqsqv90ac67kg98g9m6cfr43yfpr4-go1.5-crypto-2015-08-29/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/8xc5qw2zb18b8y6labn0b98lsrvnbk95-go1.5-net-2015-11-04/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/wfx69xmh8q9pn6wynk6pc6jlsfx958x4-go1.5-text-2015-08-27/share/go/src/github.com/rcrowley/go-metrics
github.com/syncthing/syncthing/lib/fnmatch
github.com/syncthing/syncthing/lib/ignore
go/src/github.com/syncthing/syncthing/lib/scanner/walk.go:19:2: cannot find package "github.com/rcrowley/go-metrics" in any of:
        /nix/store/b7373bfmsvkjkd7z953ygq6gq9x53kkl-go-1.5.3/share/go/src/github.com/rcrowley/go-metrics (from $GOROOT)
        /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/rcrowley/go-metrics (from $GOPATH)
        /nix/store/39nw79qp1dd9rcnxc799iamg0abh4vgl-go1.5-go-lz4-74ddf82/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/li1x7n5bc22ixp5r5pxacb59022amsfw-go1.5-du-2015-08-05/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vw9wbig5gc5112ykzp419l92nyb1xr6r-go1.5-luhn-2015-01-13/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/6xnny2bi0c15bwvfxgn2qv13rx6z5fnm-go1.5-xdr-2015-04-08/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/ppm1f4ydchnjb41k1xgxz0sjykvg35xw-go1.5-snappy-2015-07-21/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vnm92gx6gljqadb0al5cd758i8skik5s-go1.5-ratelimit-2015-06-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qhacypb046j7byidasifg2pw26w95cf-go1.5-osext-29ae4ff/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/20858bwpazwqnc68rm4p5x9vh2n13q36-go1.5-goleveldb-2015-08-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/v5kr9v1dyhwk349z07ipp4przqzg3v9c-go1.5-ginkgo-5ed93e4/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/qalfp24v5x4bf32wqh5ia7d4r0hlac76-go1.5-gomega-8adf9e1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qfcangaz55s8xzvdahwppv0jx3vvy96-go1.5-suture-1.0.1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/1h4xp9ms82h85bhxp1grxxkkm6sdy8qs-go1.5-qart-ccb109c/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/23fzqsqv90ac67kg98g9m6cfr43yfpr4-go1.5-crypto-2015-08-29/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/8xc5qw2zb18b8y6labn0b98lsrvnbk95-go1.5-net-2015-11-04/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/wfx69xmh8q9pn6wynk6pc6jlsfx958x4-go1.5-text-2015-08-27/share/go/src/github.com/rcrowley/go-metrics
github.com/syncthing/syncthing/lib/rc
github.com/syncthing/syncthing/lib/relay/protocol
github.com/syncthing/syncthing/lib/relay/client
github.com/syncthing/syncthing/lib/relay
go/src/github.com/syncthing/syncthing/lib/scanner/walk.go:19:2: cannot find package "github.com/rcrowley/go-metrics" in any of:
        /nix/store/b7373bfmsvkjkd7z953ygq6gq9x53kkl-go-1.5.3/share/go/src/github.com/rcrowley/go-metrics (from $GOROOT)
        /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/rcrowley/go-metrics (from $GOPATH)
        /nix/store/39nw79qp1dd9rcnxc799iamg0abh4vgl-go1.5-go-lz4-74ddf82/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/li1x7n5bc22ixp5r5pxacb59022amsfw-go1.5-du-2015-08-05/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vw9wbig5gc5112ykzp419l92nyb1xr6r-go1.5-luhn-2015-01-13/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/6xnny2bi0c15bwvfxgn2qv13rx6z5fnm-go1.5-xdr-2015-04-08/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/ppm1f4ydchnjb41k1xgxz0sjykvg35xw-go1.5-snappy-2015-07-21/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/vnm92gx6gljqadb0al5cd758i8skik5s-go1.5-ratelimit-2015-06-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qhacypb046j7byidasifg2pw26w95cf-go1.5-osext-29ae4ff/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/20858bwpazwqnc68rm4p5x9vh2n13q36-go1.5-goleveldb-2015-08-19/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/v5kr9v1dyhwk349z07ipp4przqzg3v9c-go1.5-ginkgo-5ed93e4/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/qalfp24v5x4bf32wqh5ia7d4r0hlac76-go1.5-gomega-8adf9e1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/9qfcangaz55s8xzvdahwppv0jx3vvy96-go1.5-suture-1.0.1/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/1h4xp9ms82h85bhxp1grxxkkm6sdy8qs-go1.5-qart-ccb109c/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/23fzqsqv90ac67kg98g9m6cfr43yfpr4-go1.5-crypto-2015-08-29/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/8xc5qw2zb18b8y6labn0b98lsrvnbk95-go1.5-net-2015-11-04/share/go/src/github.com/rcrowley/go-metrics
        /nix/store/wfx69xmh8q9pn6wynk6pc6jlsfx958x4-go1.5-text-2015-08-27/share/go/src/github.com/rcrowley/go-metrics
github.com/syncthing/syncthing/lib/stats
github.com/syncthing/syncthing/lib/tlsutil
github.com/syncthing/syncthing/lib/upnp
github.com/syncthing/syncthing/lib/versioner
can't load package: package github.com/syncthing/syncthing/script: no buildable Go source files in /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/syncthing/syncthing/script
can't load package: package github.com/syncthing/syncthing/test: no buildable Go source files in /tmp/nix-build-go1.5-syncthing-0.12.25.drv-0/go/src/github.com/syncthing/syncthing/test
builder for ‘/nix/store/iix2sx7ah88yjkr2mm0ndh11vsw2bv2k-go1.5-syncthing-0.12.25.drv’ failed with exit code 5
error: build of ‘/nix/store/iix2sx7ah88yjkr2mm0ndh11vsw2bv2k-go1.5-syncthing-0.12.25.drv’ failed
```
