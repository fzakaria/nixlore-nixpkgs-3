From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Wed, 25 Sep 2019 06:01:46 +0000
Message-ID: <68135.c534867395@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-534867395
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review on darwin shows as failing:
```
17 package failed to build:
circleci-cli conftest dcrd dcrwallet git-lfs gitaly hyperledger-fabric openshift packetbeat prometheus prometheus-apcupsd-exporter prometheus-blackbox-exporter prometheus-varnish-exporter qsyncthingtray wal-g wireguard-go wireguard-tools
```
later I'm going to review each one

nix-review on darwin output
```
$ nix-review pr 68135
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/68135/head:refs/nix-review/1
$ git worktree add /Users/marsam/.cache/nix-review/pr-68135-9/nixpkgs 2202601623faf37a7ed31dfedf4c78ed3931cc7a
Preparing worktree (detached HEAD 2202601623f)
Updating files: 100% (19883/19883), done.
HEAD is now at 2202601623f perlPackages.MustacheSimple: init at 1.3.6
$ git merge --no-commit d7225664a2714fb1b400a78841e432aaec6ac5ab
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /Users/marsam/.cache/nix-review/pr-68135-9/build.nix
builder for '/nix/store/c115pjb5wwa37hyv069bd3fdxpyscbmf-circleci-cli-0.1.5879.drv' failed with exit code 1; last 10 log lines:
  go: finding github.com/mattn/go-isatty v0.0.4
  go: finding github.com/lunixbochs/vtclean v0.0.0-20170504063817-d14193dfc626
  go: finding github.com/inconshreveable/go-update v0.0.0-20160112193335-8152e7eb6ccf
  go: finding github.com/tcnksm/go-gitconfig v0.1.2
  go: finding github.com/ulikunitz/xz v0.5.4
  go: finding github.com/google/go-github v15.0.0+incompatible
  go: finding golang.org/x/oauth2 v0.0.0-20180724155351-3d292e4d0cdc
  go: finding golang.org/x/net v0.0.0-20181220203305-927f97764cc3
  go: finding github.com/google/go-querystring v0.0.0-20170111101155-53e6ce116135
  build github.com/CircleCI-Public/circleci-cli: cannot load github.com/gobuffalo/packr/v2: github.com/gobuffalo/packr@v1.21.0: reading file:///nix/store/hh9hrfdg3gbqz37sa3hx44mkzkxpkkyw-circleci-cli-0.1.5879-go-modules/github.com/gobuffalo/packr/@v/v1.21.0.zip: Not Found
builder for '/nix/store/yyir3s7ck0n010kb0kk3453ac0cg9ln1-git-lfs-2.8.0.drv' failed with exit code 1; last 7 log lines:
  unpacking sources
  unpacking source archive /nix/store/si8k81lcp6snbj466g0jk5qf52x0hhc9-source
  source root is source
  patching sources
  configuring
  building
  go: github.com/alexbrainman/sspi@v0.0.0-20180125232955-4729b3d4d858: Get https://proxy.golang.org/github.com/alexbrainman/sspi/@v/v0.0.0-20180125232955-4729b3d4d858.mod: dial tcp: lookup proxy.golang.org: no such host
builder for '/nix/store/4gwn40xw7c5nmxg6p4wmvk9ypy0k7lm8-dcrd-1.1.2.drv' failed with exit code 1; last 10 log lines:
  unpacking source archive /nix/store/4r9ixi5q1w2y4bnnh76rs603n8r44dyk-dcrd
  source root is dcrd
  patching sources
  configuring
  building
  The following issues were found in Gopkg.toml:
  
    ✗ unable to deduce repository and source type for "golang.org/x/crypto": unable to read metadata: unable to fetch raw metadata: failed HTTP request to URL "http://golang.org/x/crypto?go-get=1": Get http://golang.org/x/crypto?go-get=1: dial tcp: lookup golang.org: no such host
  
  ProjectRoot name validation failed
builder for '/nix/store/js9z6yf77r0lh6g0p2yzvbxxlbwjgfnd-dcrwallet-1.1.2.drv' failed with exit code 1; last 10 log lines:
  configuring
  building
  The following issues were found in Gopkg.toml:
  
    ✗ unable to deduce repository and source type for "golang.org/x/net": unable to read metadata: unable to fetch raw metadata: failed HTTP request to URL "http://golang.org/x/net?go-get=1": Get http://golang.org/x/net?go-get=1: dial tcp: lookup golang.org: no such host
    ✗ unable to deduce repository and source type for "google.golang.org/grpc": unable to read metadata: unable to fetch raw metadata: failed HTTP request to URL "http://google.golang.org/grpc?go-get=1": Get http://google.golang.org/grpc?go-get=1: dial tcp: lookup google.golang.org: no such host
    ✗ unable to deduce repository and source type for "golang.org/x/sync": unable to read metadata: unable to fetch raw metadata: failed HTTP request to URL "http://golang.org/x/sync?go-get=1": Get http://golang.org/x/sync?go-get=1: dial tcp: lookup golang.org: no such host
    ✗ unable to deduce repository and source type for "golang.org/x/crypto": unable to read metadata: unable to fetch raw metadata: failed HTTP request to URL "http://golang.org/x/crypto?go-get=1": Get http://golang.org/x/crypto?go-get=1: dial tcp: lookup golang.org: no such host
  
  ProjectRoot name validation failed
builder for '/nix/store/3xsphpidvpsrl5nnmbhf43kvsj2z15as-apcupsd-exporter-unstable-2019-03-14.drv' failed with exit code 1; last 10 log lines:
  github.com/mdlayher/apcupsd_exporter.testCollector(0xc000144200, 0x15629a0, 0xc0001a4000, 0x0, 0x0, 0x0)
  	/private/tmp/nix-build-apcupsd-exporter-unstable-2019-03-14.drv-0/go/src/github.com/mdlayher/apcupsd_exporter/apcupsdexporter_test.go:18 +0x14f
  github.com/mdlayher/apcupsd_exporter.TestUPSCollector.func1(0xc000144200)
  	/private/tmp/nix-build-apcupsd-exporter-unstable-2019-03-14.drv-0/go/src/github.com/mdlayher/apcupsd_exporter/upscollector_test.go:72 +0x6e
  testing.tRunner(0xc000144200, 0xc00013a240)
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/testing/testing.go:909 +0xc9
  created by testing.(*T).Run
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/testing/testing.go:960 +0x350
  FAIL	github.com/mdlayher/apcupsd_exporter	0.019s
  FAIL
builder for '/nix/store/i81gc3r1i99yd9smkhxi3bj4f43i3sqy-blackbox_exporter-0.15.1.drv' failed with exit code 1; last 10 log lines:
  net/http/httptest.NewServer(0x17ae920, 0x1701f48, 0x0)
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/net/http/httptest/server.go:99 +0x27
  github.com/prometheus/blackbox_exporter.TestPrometheusTimeoutHTTP(0xc00012a300)
  	/private/tmp/nix-build-blackbox_exporter-0.15.1.drv-0/go/src/github.com/prometheus/blackbox_exporter/main_test.go:46 +0x4e
  testing.tRunner(0xc00012a300, 0x1701f58)
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/testing/testing.go:909 +0xc9
  created by testing.(*T).Run
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/testing/testing.go:960 +0x350
  FAIL	github.com/prometheus/blackbox_exporter	0.023s
  FAIL
builder for '/nix/store/lrjz5956nz8yd37plihwnpyhb54xyk5w-packetbeat-6.8.3.drv' failed with exit code 1; last 10 log lines:
  github.com/elastic/beats/vendor/github.com/ericchiang/k8s/apis/apps/v1beta1
  github.com/elastic/beats/vendor/github.com/ericchiang/k8s/apis/extensions/v1beta1
  github.com/elastic/beats/libbeat/common/kubernetes
  github.com/elastic/beats/libbeat/autodiscover/providers/kubernetes
  github.com/elastic/beats/libbeat/processors/add_kubernetes_metadata
  github.com/elastic/beats/packetbeat/processor/add_kubernetes_metadata
  github.com/elastic/beats/libbeat/cmd/instance
  github.com/elastic/beats/libbeat/cmd/test
  github.com/elastic/beats/libbeat/cmd/export
  github.com/elastic/beats/libbeat/cmd
builder for '/nix/store/8ch1ckdjvzk1ikdkmak2cmm3yh15zsj2-prometheus_varnish_exporter-1.5.1.drv' failed with exit code 1; last 10 log lines:
    -web.health-path string
      	Path under which to expose healthcheck. Disabled unless configured.
    -web.listen-address string
      	Address on which to expose metrics and web interface. (default ":9131")
    -web.telemetry-path string
      	Path under which to expose metrics. (default "/metrics")
    -with-go-metrics
      	Export go runtime and http handler metrics
  FAIL	github.com/jonnenauha/prometheus_varnish_exporter	0.015s
  FAIL
builder for '/nix/store/ijv3ffjb055ayhmlzgc81wy68rwkba4i-ruby2.6.4-grpc-1.19.0.drv' failed with exit code 1; last 10 log lines:
  	--with-make-prog
  	--without-make-prog
  	--srcdir=.
  	--curdir
  	--ruby=/nix/store/9lywmsbfjcwjgdfvp6p9whx8gl3hyf71-ruby-2.6.4/bin/$(RUBY_BASE_NAME)
  
  extconf failed, exit code 1
  
  Gem files will remain installed in /nix/store/fymzmgxbhyh3j32k0kbls1gflfl0jvjy-ruby2.6.4-grpc-1.19.0/lib/ruby/gems/2.6.0/gems/grpc-1.19.0 for inspection.
  Results logged to /nix/store/fymzmgxbhyh3j32k0kbls1gflfl0jvjy-ruby2.6.4-grpc-1.19.0/lib/ruby/gems/2.6.0/extensions/x86_64-darwin-17/2.6.0/grpc-1.19.0/gem_make.out
cannot build derivation '/nix/store/583iisxsib0iidl1d1hxg0y8w9f6hqsa-ruby2.6.4-gitaly-proto-1.36.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/msiidn02rbfy5f8fv6bgqqvl6wilyzn2-ruby2.6.4-gitlab-labkit-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pwagbxv5kviqalzw5dchpnr5ws0n999z-gitaly-env.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lsmq66bqdqaq21ngbkzzvf7k36br2cak-wrapped-ruby-gitaly-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1xgv6pnlq69wxw5n1cn5rhyriq004db3-gitaly-1.53.2.drv': 1 dependencies couldn't be built
builder for '/nix/store/kp1hcf93jg8vjy5lycxcanlwlmlfmq6c-wireguard-go-0.0.20190517.drv' failed with exit code 1; last 10 log lines:
  building
  go/src/git.zx2c4.com/wireguard-go/main.go:18:2: cannot find package "golang.zx2c4.com/wireguard/device" in any of:
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/golang.zx2c4.com/wireguard/device (from $GOROOT)
  	/private/tmp/nix-build-wireguard-go-0.0.20190517.drv-0/go/src/golang.zx2c4.com/wireguard/device (from $GOPATH)
  go/src/git.zx2c4.com/wireguard-go/main.go:19:2: cannot find package "golang.zx2c4.com/wireguard/ipc" in any of:
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/golang.zx2c4.com/wireguard/ipc (from $GOROOT)
  	/private/tmp/nix-build-wireguard-go-0.0.20190517.drv-0/go/src/golang.zx2c4.com/wireguard/ipc (from $GOPATH)
  go/src/git.zx2c4.com/wireguard-go/main.go:20:2: cannot find package "golang.zx2c4.com/wireguard/tun" in any of:
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/golang.zx2c4.com/wireguard/tun (from $GOROOT)
  	/private/tmp/nix-build-wireguard-go-0.0.20190517.drv-0/go/src/golang.zx2c4.com/wireguard/tun (from $GOPATH)
cannot build derivation '/nix/store/qmjxj6iqzwjlqqwanfzc08c1qpqxxgvl-wireguard-tools-0.0.20190913.drv': 1 dependencies couldn't be built
hash mismatch in fixed-output derivation '/nix/store/v8x2i02hkj88zylwhkjpfqskbbxlv8p6-conftest-0.12.0-go-modules':
  wanted: sha256:023j34yjgp3asysrjbls86nvhf51d1n86ll3db493rsivlcm0m5q
  got:    sha256:0p91rw8vzp3d7b73cdfni1v5mw75zzcf0yk5f5bcznxc3j3r4ild
cannot build derivation '/nix/store/1abngpgh9za76j9x9spn2qp04sgjlg41-conftest-0.12.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/9g2dvqiy244z8lhg4ssazkk8hawwg2x9-prometheus-2.12.0.drv' failed with exit code 1; last 10 log lines:
  github.com/prometheus/prometheus/tsdb/cmd/tsdb
  github.com/prometheus/prometheus/tsdb/test
  go build github.com/prometheus/prometheus/tsdb/test: no non-test Go files in /private/tmp/nix-build-prometheus-2.12.0.drv-0/go/src/github.com/prometheus/prometheus/tsdb/test
  github.com/prometheus/prometheus/tsdb/testutil
  github.com/prometheus/prometheus/tsdb/tsdbutil
  running tests
  compilation error :go: cloud.google.com/go@v0.44.1: Get https://proxy.golang.org/cloud.google.com/go/@v/v0.44.1.mod: dial tcp: lookup proxy.golang.org: no such host
   
  FAIL	github.com/prometheus/prometheus/cmd/prometheus	24.188s
  FAIL
builder for '/nix/store/1r8ywf0d2xmxf922zysp8dqf7dm5mb26-hyperledger-fabric-1.3.0.drv' failed with exit code 1; last 10 log lines:
          No future change is possible.  Bailing out early after 0.485s.
          Expected
              <int>: 1
          to match exit code:
              <int>: 2
      --- FAIL: TestPluginLoadingFailure/ENDORSERS_ESCC (0.50s)
          testing.go:864: test executed panic(nil) or runtime.Goexit: subtest may have called FailNow on a parent test
  FAIL
  FAIL	github.com/hyperledger/fabric/peer	41.888s
  FAIL
builder for '/nix/store/zncvy20r3vls5c14dqr39aql77wqy9ws-wal-g-0.2.0.drv' failed with exit code 1; last 10 log lines:
  io/ioutil.ReadAll(...)
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/io/ioutil/ioutil.go:45
  github.com/wal-g/wal-g/walg_test_test.TestEncryptionCycle(0xc000126100)
  	/private/tmp/nix-build-wal-g-0.2.0.drv-0/go/src/github.com/wal-g/wal-g/walg_test/crypto_test.go:84 +0x2ec
  testing.tRunner(0xc000126100, 0x47eb8d8)
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/testing/testing.go:909 +0xc9
  created by testing.(*T).Run
  	/nix/store/8pj3xl5xjh5gff89c2mx725z51smg049-go-1.13/share/go/src/testing/testing.go:960 +0x350
  FAIL	github.com/wal-g/wal-g/walg_test	2.569s
  FAIL
builder for '/nix/store/7a3bqkwfairlgnixvh6ic966rbk4vyw6-openshift-origin-3.11.0.drv' failed with exit code 2; last 10 log lines:
  configuring
  building
  hack/build-go.sh cmd/oc cmd/openshift 
  ++ Building go targets for darwin/amd64: cmd/oc cmd/openshift
  which: no gdu in (/private/tmp/nix-build-openshift-origin-3.11.0.drv-0/go/src/github.com/openshift/origin/_output/local/bin/darwin/amd64:/private/tmp/nix-build-openshift-origin-3.11.0.drv-0/go:/nix/store/50d4z6i73rkb9wc7qh1083csxsxws7gk-go-1.12.9/share/go:/nix/store/50d4z6i73rkb9wc7qh1083csxsxws7gk-go-1.12.9/share/go/bin:/nix/store/2zjv3km94yfl577qnhgxydrzmzn14qpi-remove-references-to/bin:/nix/store/50d4z6i73rkb9wc7qh1083csxsxws7gk-go-1.12.9/bin:/nix/store/w1ndj6ah2y7gbxjax7hlwrd2k319i850-govers-20160623-77fd787-bin/bin:/nix/store/hi40vi42w2rnf9pflyhmsalcj5jf2bsv-clang-wrapper-7.1.0/bin:/nix/store/m6jwkbhyjn5yip6fblh4g45sah01y2dn-clang-7.1.0/bin:/nix/store/x6a3r9rsazlildaxzqay73scy6nv1inz-coreutils-8.31/bin:/nix/store/mybndcc9i2k8bbjh3i8g26g8c8ghjmf1-cctools-binutils-darwin-wrapper/bin:/nix/store/akr0429h46w5v1vd8wh6m848y2r5m0zw-cctools-binutils-darwin/bin:/nix/store/x6a3r9rsazlildaxzqay73scy6nv1inz-coreutils-8.31/bin:/nix/store/bp1vc6ar57f5jby6sgfy0lr7iyqfyk4w-which-2.21/bin:/nix/store/1k91cpc6wbvzvi9dagx26l2h4js02gb9-rsync-3.1.3/bin:/nix/store/vpw7sfgi97757dkx4h0wxfgzp8zxvzl6-go-bindata-20151023-a0ff256-bin/bin:/nix/store/q1f1pmchkkx8yh9g0wz7gm68n2g0qq6h-libkrb5-1.17-dev/bin:/nix/store/hy8x74slxcmzihwj5sx9qngwl2scs34z-libkrb5-1.17/bin:/nix/store/hi40vi42w2rnf9pflyhmsalcj5jf2bsv-clang-wrapper-7.1.0/bin:/nix/store/m6jwkbhyjn5yip6fblh4g45sah01y2dn-clang-7.1.0/bin:/nix/store/x6a3r9rsazlildaxzqay73scy6nv1inz-coreutils-8.31/bin:/nix/store/mybndcc9i2k8bbjh3i8g26g8c8ghjmf1-cctools-binutils-darwin-wrapper/bin:/nix/store/akr0429h46w5v1vd8wh6m848y2r5m0zw-cctools-binutils-darwin/bin:/nix/store/x6a3r9rsazlildaxzqay73scy6nv1inz-coreutils-8.31/bin:/nix/store/x6a3r9rsazlildaxzqay73scy6nv1inz-coreutils-8.31/bin:/nix/store/n28lrd2d4r8igfbwy5g3r6661g0jy3ry-findutils-4.7.0/bin:/nix/store/318c43wf18r10zaykachddkcymm7br5q-diffutils-3.7/bin:/nix/store/bzyz51whcvcpy2xpdc2hf6yrrvjyawdj-gnused-4.7/bin:/nix/store/4srqly43mp9b7jnb3cxiz92la2s2z5rs-gnugrep-3.3/bin:/nix/store/ykv2r00m968fvxhkcv2n6hm37qilz9m3-gawk-5.0.1/bin:/nix/store/qmmjygjchy30pkkcm56hiy6amp1nlafy-gnutar-1.32/bin:/nix/store/7xyf9300r9rpliwksmmghm49rgj79c6g-gzip-1.10/bin:/nix/store/7z18kllrbd44vdy6ri93nv15gj09bcxd-bzip2-1.0.6.0.1-bin/bin:/nix/store/zjpd32jlgl0rhy08k19mr33sshwf02g0-gnumake-4.2.1/bin:/nix/store/9jd5ihjm10rwm3m6aj1wwbyx7f3cc902-bash-4.4-p23/bin:/nix/store/ma17dsn2d1rw3wjldmmn1i6mas64r4rn-patch-2.7.6/bin:/nix/store/sdw0bhkj2jyk9hkrng4s2fx47v9f4w6l-xz-5.2.4-bin/bin)
  /private/tmp/nix-build-openshift-origin-3.11.0.drv-0/go/src/github.com/openshift/origin/hack/lib/util/text.sh: line 49: tput: command not found
  /private/tmp/nix-build-openshift-origin-3.11.0.drv-0/go/src/github.com/openshift/origin/hack/lib/util/text.sh: line 25: tput: command not found
  /private/tmp/nix-build-openshift-origin-3.11.0.drv-0/go/src/github.com/openshift/origin/hack/lib/util/text.sh: line 25: tput: command not found
  /private/tmp/nix-build-openshift-origin-3.11.0.drv-0/go/src/github.com/openshift/origin/hack/lib/util/text.sh: line 25: tput: command not found
  make: *** [Makefile:43: all] Error 127
builder for '/nix/store/lfgnrkbk8mpmywd40ylbr9mgb97vzrhn-qtwebengine-5.11.3.drv' failed with exit code 2; last 10 log lines:
  warning: unknown warning option '-Wno-class-memaccess'; did you mean '-Wno-class-varargs'? [-Wunknown-warning-option]
  1 warning generated.
  ninja: build stopped: subcommand failed.
  Command '['ninja', '-C', '/private/tmp/nix-build-qtwebengine-5.11.3.drv-0/qtwebengine-everywhere-src-5.11.3/src/3rdparty/chromium/tools/gn/out/Release', '-w', 'dupbuild=err', 'gn']' returned non-zero exit status 1
  Project ERROR: GN build error!
  make[2]: *** [Makefile:60: sub-gn-pro-make_first] Error 3
  make[2]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.11.3.drv-0/qtwebengine-everywhere-src-5.11.3/src/buildtools'
  make[1]: *** [Makefile:54: sub-buildtools-make_first] Error 2
  make[1]: Leaving directory '/private/tmp/nix-build-qtwebengine-5.11.3.drv-0/qtwebengine-everywhere-src-5.11.3/src'
  make: *** [Makefile:47: sub-src-make_first] Error 2
cannot build derivation '/nix/store/70gqrqwhgs8qc9c2idyiaxrxp2bngq03-qsyncthingtray-0.5.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g80113lh9823qjqc47i3v0akdkw0sdlc-env.drv': 17 dependencies couldn't be built
[0 built (16 failed), 0.0 MiB DL]
error: build of '/nix/store/g80113lh9823qjqc47i3v0akdkw0sdlc-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/68135
21 package are marked as broken and were skipped:
aws-okta bazel-remote bettercap buildah datadog-agent interlock journalbeat journalbeat6 journalbeat7 magnetico meguca pond prometheus-postfix-exporter prometheus-snmp-exporter python27Packages.syncthing-gtk python37Packages.syncthing-gtk sampler syncthing-gtk syncthing-tray systrayhelper terragrunt

17 package failed to build:
circleci-cli conftest dcrd dcrwallet git-lfs gitaly hyperledger-fabric openshift packetbeat prometheus prometheus-apcupsd-exporter prometheus-blackbox-exporter prometheus-varnish-exporter qsyncthingtray wal-g wireguard-go wireguard-tools

557 package were build:
aerc amass amazon-ecr-credential-helper aminal antibody aptly archiver argo asmfmt assh autospotting awless aws-env aws-iam-authenticator aws-rotate-key aws-vault azure-storage-azcopy azure-vhd-utils buildozer bazelisk blockbook blsd boohu boringssl bosun brig browserpass browsh buildkit buildkite-agent buildkite-agent3 c14 caddy cayley certigo certstrap cfssl chezmoi clair claws cli53 cloud-nuke cloud-print-connector cloud-sql-proxy cloudflared cloudfoundry-cli cockroachdb codesearch cointop compile-daemon confd consul consul-alerts consul-template container-linux-config-transpiler coredns corgi cri-tools croc ctop cue curl_unix_socket dashing datadog-process-agent dbmate deadcode deis deisctl delve demoit dep dep2nix desync devd dex-oidc dgraph direnv diskrsync dive dnscrypt-proxy2 docker docker-credential-gcr docker-distribution docker-gc docker-ls docker-machine docker-machine-kvm docker-machine-kvm2 docker-machine-xhyve docker_18_09 doctl docui documize-community drive drone drone-cli duplicacy easyjson echoip ecs-agent ejson eksctl elfinfo elvish envconsul envdir envsubst errcheck evmdis exercism fac filebeat filebeat7 filegive fluxctl fly fsql fzf gauge gawp gcsfuse gdrive gh-ost ghq git-lfs1 git-sizer git-town gitAndTools.git-annex-remote-b2 gitAndTools.git-appraise gitAndTools.git-bug gitAndTools.grv gitAndTools.hub gitAndTools.lab lefthook gitea gitlab-runner gitlab-shell gitlab-workhorse glide gllvm glock gnatsd go go-2fa go-bindata go-bindata-assetfs go-check go-dependency-manager go-ethereum go-jira go-jsonnet go-junit-report go-langserver go-md2man go-motion go-mtpfs go-outline go-protobuf go-repo-root go-symbols go-tools go-upower-notify go2nix goa gocode gocode-gomod goconst goconvey gocryptfs gocyclo godef gofumpt gogetdoc gogs gohai goklp golangci-lint golint gometalinter gomodifytags gomuks gopass gopkgs goreman gosec gotags gotests gotools gotop gotty govc govendor govers gox grafana_reporter gron grpcurl gsctl guardian-agent gucci gx gx-go harmonist hcloud heapster heartbeat heartbeat7 helmfile heptio-ark hetzner-kube hivemind holochain-go hologram hound httplab hugo hydron i3cat iamy ical2org iferr impl ineffassign influxdb interfacer ipfs-cluster ipfs-migrator ipget jd jid jmespath joker jp json2hcl jump jx k6 k9s kail kbfs kexpand keybase kind kompose kontemplate kops kops_1_12 kt kube-aws kube-prompt kubecfg kubectl kubectx kubeless kubernetes kubernetes-helm kubeval kubicorn kustomize lazydocker lazygit leaps lego lf linkerd linuxkit loccount madonctl mage mailhog maligned manul marathonctl massren matterbridge matterircd mattermost mautrix-whatsapp meme mesos-dns metricbeat metricbeat7 micro miniflux minify minikube minio minio-client mirrorbits mkcert mm mmake mmark moby mod modd mongodb-tools mop morph morty mqtt-bench mtail mustache-go mynewt-newt nats-streaming-server nfpm nginx-sso ngrok-1 nix-prefetch-docker nix-store-gcs-proxy nixops-dns nomad notary noti nsq oauth2_proxy obfs4 oci-image-tool oh out-of-tree overmind pachyderm packer packet packetbeat7 pcstat pdfcpu peco perkeep pet pgcenter pgmetrics phraseapp-client pigeon platinum-searcher powerline-go pprof prom2json prometheus-alertmanager prometheus-aws-s3-exporter prometheus-bind-exporter prometheus-collectd-exporter prometheus-consul-exporter prometheus-dnsmasq-exporter prometheus-dovecot-exporter prometheus-fritzbox-exporter prometheus-gitlab-ci-pipelines-exporter prometheus-haproxy-exporter prometheus-json-exporter prometheus-mesos-exporter prometheus-minio-exporter prometheus-mysqld-exporter prometheus-nginx-exporter prometheus-node-exporter prometheus-openvpn-exporter prometheus-postgres-exporter prometheus-pushgateway prometheus-rabbitmq-exporter prometheus-statsd-exporter prometheus-surfboard-exporter prometheus-unifi-exporter proto-contrib protoc-gen-doc prototool pup python37Packages.jupyter-repo2docker qbec qr-filetransfer quicktemplate rclone reflex reftools restic restic-rest-server reviewdog richgo s3gof3r saml2aws scaleway-cli sensu-go-agent sensu-go-backend sensu-go-cli serfdom shadowfox shfmt sift simplehttp2server skaffold skopeo skydns slack-term smimesign sonobuoy sops ssm-agent statik stern styx subfinder sudolikeaboss syncthing syncthing-cli syncthing-discovery syncthing-relay systemd-journal2gelf tegola teleconsole telegraf teleport terminal-parrot terracognita terraform terraform-docs terraform-inventory terraform-providers.acme terraform-providers.alicloud terraform-providers.ansible terraform-providers.archive terraform-providers.arukas terraform-providers.atlas terraform-providers.aws terraform-providers.azuread terraform-providers.azurerm terraform-providers.azurestack terraform-providers.bigip terraform-providers.bitbucket terraform-providers.brightbox terraform-providers.chef terraform-providers.circonus terraform-providers.clc terraform-providers.cloudflare terraform-providers.cloudscale terraform-providers.cloudstack terraform-providers.cobbler terraform-providers.consul terraform-providers.datadog terraform-providers.digitalocean terraform-providers.dme terraform-providers.dns terraform-providers.dnsimple terraform-providers.docker terraform-providers.dyn terraform-providers.external terraform-providers.fastly terraform-providers.flexibleengine terraform-providers.gandi terraform-providers.github terraform-providers.gitlab terraform-providers.google terraform-providers.google-beta terraform-providers.grafana terraform-providers.hcloud terraform-providers.hedvig terraform-providers.helm terraform-providers.heroku terraform-providers.http terraform-providers.huaweicloud terraform-providers.ibm terraform-providers.icinga2 terraform-providers.ignition terraform-providers.influxdb terraform-providers.kubernetes terraform-providers.librato terraform-providers.linode terraform-providers.local terraform-providers.logentries terraform-providers.logicmonitor terraform-providers.mailgun terraform-providers.matchbox terraform-providers.mysql terraform-providers.netlify terraform-providers.newrelic terraform-providers.nixos terraform-providers.nomad terraform-providers.ns1 terraform-providers.nsxt terraform-providers.null terraform-providers.nutanix terraform-providers.oci terraform-providers.oneandone terraform-providers.opc terraform-providers.openstack terraform-providers.opentelekomcloud terraform-providers.opsgenie terraform-providers.oraclepaas terraform-providers.ovh terraform-providers.packet terraform-providers.pagerduty terraform-providers.panos terraform-providers.postgresql terraform-providers.powerdns terraform-providers.profitbricks terraform-providers.rabbitmq terraform-providers.rancher terraform-providers.random terraform-providers.rightscale terraform-providers.rundeck terraform-providers.runscope terraform-providers.scaleway terraform-providers.secret terraform-providers.segment terraform-providers.selectel terraform-providers.skytap terraform-providers.softlayer terraform-providers.spotinst terraform-providers.statuscake terraform-providers.telefonicaopencloud terraform-providers.template terraform-providers.tencentcloud terraform-providers.terraform terraform-providers.tfe terraform-providers.tls terraform-providers.triton terraform-providers.ucloud terraform-providers.ultradns terraform-providers.vault terraform-providers.vcd terraform-providers.vsphere terraform-providers.yandex terraform_0_11 tewisay textql tflint thanos tilt timescaledb-parallel-copy timescaledb-tune todoist todolist toxiproxy traefik trezord tychus ua uchiwa unconvert up vale vault vgo2nix vimPlugins.youcompleteme vndr vultr webhook websocketd wego ws wuzz xmloscopy xmonad-log xmpp-client xurls yaml2json ycmd yj yq-go zabbixctl

[0.0 MiB DL]
error: build log of '/nix/store/1abngpgh9za76j9x9spn2qp04sgjlg41-conftest-0.12.0.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/1xgv6pnlq69wxw5n1cn5rhyriq004db3-gitaly-1.53.2.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/70gqrqwhgs8qc9c2idyiaxrxp2bngq03-qsyncthingtray-0.5.8.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/qmjxj6iqzwjlqqwanfzc08c1qpqxxgvl-wireguard-tools-0.0.20190913.drv' is not available
```
