From: "fredericc30" <fredericc30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipfs-cluster: build fail with pkgs.ipfs-cluster declared in configuration.nix
Date: Tue, 29 Dec 2026 17:56:54 +0000
Message-ID: <609041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609041
X-GitHub-Login: fredericc30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

since 26.11 upgrade, ipfs-cluster won't install anymore. With configuration.nix declaration pkgs.cluster.

### Steps to reproduce

`nixos-rebuild switch --sudo `
With pkgs.ipfs-cluster declared

### Minimal reproducer

```nix

```

### Expected behaviour

Usually, until 26.11, build properly

### Screenshots

_No response_

### Relevant log output

```console
`nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/26.11.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.ipfs-cluster'
unpacking 'https://github.com/NixOS/nixpkgs/archive/26.11.tar.gz' into the Git cache...
this derivation will be built:
  /nix/store/mdabyq0wkhrm05niy17mqjb93j572s8p-ipfs-cluster-1.1.6.drv
these 45 paths will be fetched (141.5 MiB download, 633.5 MiB unpacked):
  /nix/store/2vk2zh922p1zz1gpmpx7p57hn4pcmqgx-acl-2.4.0
  /nix/store/mr8ndhvq9rgvrvhm4jl7wkfnfi9270f3-attr-2.6.0
  /nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20
  /nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46
  /nix/store/wrw87gl03cnjk8zkfizd6nqy0nqfn3sr-binutils-2.46-lib
  /nix/store/xp6bgs9fzbdy5xxqp6dfxnpv89rgald7-binutils-wrapper-2.46
  /nix/store/dxadizkrkw5wspxdvcdfw61n898vxpqr-bzip2-1.0.8
  /nix/store/1kjh8cpqb5kq3mp9pivbwvylkz5rx7h2-bzip2-1.0.8-bin
  /nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12
  /nix/store/ym81ma4pixl0kjn4msp9691djr7x63py-diffutils-3.12
  /nix/store/072yhx107inz4lypqbykb92v736z6h9w-ed-1.22.6
  /nix/store/171f4icwmdmzyya46vkxyvy5h7grvy4j-expand-response-params
  /nix/store/y10gkgd3bbwd94891v3786zl476jw466-file-5.48
  /nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0
  /nix/store/f0jgqrblv8pzpqgi4ixr4wjm4dz2k9kc-gawk-5.4.1
  /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0
  /nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib
  /nix/store/clq9dqh863jnyl7rl9m1zk5vaq7ijlsy-gcc-16.2.0-libgcc
  /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0
  /nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57
  /nix/store/ddldjyi99ad1ya9c5vjwhahaxpqjdblp-glibc-2.44-57-bin
  /nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev
  /nix/store/95i4m8d2nsqw9wfc76m686kmjw0j56b6-gmp-6.3.0
  /nix/store/jmxm3v4nd733hzc03sp4hwy51050wkd2-gmp-with-cxx-6.3.0
  /nix/store/0q1sb7djn1ch3npi5lqihi0y512q47vq-gnu-config-2024-01-01
  /nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12
  /nix/store/mplc4ilvbcpfcmg8z01v4jxbcyri7ipv-gnumake-4.4.1
  /nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10
  /nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35
  /nix/store/94mdpmz6bvm0mib9db3b2shbf4dlzlzf-go-1.27.4
  /nix/store/y9qqhn4h4nbma6dysa0bfg0lqzqa7ap0-gzip-1.15
  /nix/store/l04ncbnwbhpm4jy2mh2ps06r7l2pppkv-iana-etc-20251215
  /nix/store/l667wjlysqd9lg108zp481611agsqv1d-isl-0.20
  /nix/store/mam74n87wi055ddy532ngp8qzs0bk3qp-libmpc-1.4.1
  /nix/store/ccaj935vb2lzx4yrp89k3qfbkjrkzjz2-mailcap-2.1.54
  /nix/store/kzjh509k8b4dsbkbn0hq50cmnafnv581-mpfr-4.2.2
  /nix/store/9y0m2c47p9csgb40m7r4jvlykgkm8psi-patch-2.8.1
  /nix/store/v8rvs8a53pimhkhr4x6k8mqdnr2l171r-patchelf-0.15.2
  /nix/store/0xv35fl53r5j8l99wcxqy417bx98ldn1-pcre2-10.49
  /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux
  /nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f
  /nix/store/kkzsczf0024wkqp1xvn0ma4bcqqacvsg-update-autotools-gnu-config-scripts-hook
  /nix/store/c8gzfzrcv7ydjj3lwhyai2v0r6rv7j76-xz-5.8.4
  /nix/store/i9s93672l2rbsbrwv4qn8dxb29vakc0m-xz-5.8.4-bin
  /nix/store/chbc3fmijyvb0nb60llgvdd9x7m71lm3-zlib-1.4
copying path '/nix/store/l04ncbnwbhpm4jy2mh2ps06r7l2pppkv-iana-etc-20251215' from 'https://cache.nixos.org'...
copying path '/nix/store/ccaj935vb2lzx4yrp89k3qfbkjrkzjz2-mailcap-2.1.54' from 'https://cache.nixos.org'...
copying path '/nix/store/3y4v0xwjyr7mv8k9qmp72qk6dhzcdd8s-tzdata-2026f' from 'https://cache.nixos.org'...
copying path '/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57' from 'https://cache.nixos.org'...
copying path '/nix/store/0q1sb7djn1ch3npi5lqihi0y512q47vq-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/clq9dqh863jnyl7rl9m1zk5vaq7ijlsy-gcc-16.2.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/kkzsczf0024wkqp1xvn0ma4bcqqacvsg-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2vk2zh922p1zz1gpmpx7p57hn4pcmqgx-acl-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mr8ndhvq9rgvrvhm4jl7wkfnfi9270f3-attr-2.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20' from 'https://cache.nixos.org'...
copying path '/nix/store/dxadizkrkw5wspxdvcdfw61n898vxpqr-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/171f4icwmdmzyya46vkxyvy5h7grvy4j-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/072yhx107inz4lypqbykb92v736z6h9w-ed-1.22.6' from 'https://cache.nixos.org'...
copying path '/nix/store/f0jgqrblv8pzpqgi4ixr4wjm4dz2k9kc-gawk-5.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/mplc4ilvbcpfcmg8z01v4jxbcyri7ipv-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ddldjyi99ad1ya9c5vjwhahaxpqjdblp-glibc-2.44-57-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/y9qqhn4h4nbma6dysa0bfg0lqzqa7ap0-gzip-1.15' from 'https://cache.nixos.org'...
copying path '/nix/store/95i4m8d2nsqw9wfc76m686kmjw0j56b6-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xk4m40bir79r77dpd4fhn07mqglby6mx-gnused-4.10' from 'https://cache.nixos.org'...
copying path '/nix/store/0xv35fl53r5j8l99wcxqy417bx98ldn1-pcre2-10.49' from 'https://cache.nixos.org'...
copying path '/nix/store/c8gzfzrcv7ydjj3lwhyai2v0r6rv7j76-xz-5.8.4' from 'https://cache.nixos.org'...
copying path '/nix/store/chbc3fmijyvb0nb60llgvdd9x7m71lm3-zlib-1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1kjh8cpqb5kq3mp9pivbwvylkz5rx7h2-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/9y0m2c47p9csgb40m7r4jvlykgkm8psi-patch-2.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/wrw87gl03cnjk8zkfizd6nqy0nqfn3sr-binutils-2.46-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y10gkgd3bbwd94891v3786zl476jw466-file-5.48' from 'https://cache.nixos.org'...
copying path '/nix/store/94mdpmz6bvm0mib9db3b2shbf4dlzlzf-go-1.27.4' from 'https://cache.nixos.org'...
copying path '/nix/store/i9s93672l2rbsbrwv4qn8dxb29vakc0m-xz-5.8.4-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3fpypqjc14mk3ijpibayff6kcyw4vaqn-gnugrep-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/l667wjlysqd9lg108zp481611agsqv1d-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/kzjh509k8b4dsbkbn0hq50cmnafnv581-mpfr-4.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mam74n87wi055ddy532ngp8qzs0bk3qp-libmpc-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jmxm3v4nd733hzc03sp4hwy51050wkd2-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1r4l0ml67smnxb4abbym0mhl3m8bfzg6-binutils-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/v8rvs8a53pimhkhr4x6k8mqdnr2l171r-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g57zg1bh6jvpzvzdpn0x6dlkcdfh55wm-coreutils-9.12' from 'https://cache.nixos.org'...
copying path '/nix/store/ym81ma4pixl0kjn4msp9691djr7x63py-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/5mfxpbn04hqh7prby4qlrkqz6xg2rs85-findutils-4.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xp6bgs9fzbdy5xxqp6dfxnpv89rgald7-binutils-wrapper-2.46' from 'https://cache.nixos.org'...
copying path '/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/mdabyq0wkhrm05niy17mqjb93j572s8p-ipfs-cluster-1.1.6.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/i5k0f5haj4yyc1kf2q7f7xmrybj4mlp6-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./adder
Building subPackage ./adder/adderutils
Building subPackage ./adder/ipfsadd
Building subPackage ./adder/sharding
Building subPackage ./adder/single
Building subPackage ./allocator/balanced
Building subPackage ./api
Building subPackage ./api/common
Building subPackage ./api/common/test
Building subPackage ./api/ipfsproxy
Building subPackage ./api/pb
Building subPackage ./api/pinsvcapi
Building subPackage ./api/pinsvcapi/pinsvc
Building subPackage ./api/rest
Building subPackage ./api/rest/client
Building subPackage ./cmd/ipfs-cluster-ctl
Building subPackage ./cmd/ipfs-cluster-follow
# github.com/cockroachdb/swiss
vendor/github.com/cockroachdb/swiss/map.go:286:7: undefined: hashFn
vendor/github.com/cockroachdb/swiss/map.go:337:14: undefined: getRuntimeHasher
vendor/github.com/cockroachdb/swiss/map.go:338:22: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/map.go:600:23: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/map.go:649:19: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/map.go:670:20: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/options.go:30:14: undefined: hashFn
error: Cannot build '/nix/store/mdabyq0wkhrm05niy17mqjb93j572s8p-ipfs-cluster-1.1.6.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7wrs8njcbdik5q3ghm07l498f0z0ncp6-ipfs-cluster-1.1.6
       Last 25 log lines:
       > Building subPackage ./adder
       > Building subPackage ./adder/adderutils
       > Building subPackage ./adder/ipfsadd
       > Building subPackage ./adder/sharding
       > Building subPackage ./adder/single
       > Building subPackage ./allocator/balanced
       > Building subPackage ./api
       > Building subPackage ./api/common
       > Building subPackage ./api/common/test
       > Building subPackage ./api/ipfsproxy
       > Building subPackage ./api/pb
       > Building subPackage ./api/pinsvcapi
       > Building subPackage ./api/pinsvcapi/pinsvc
       > Building subPackage ./api/rest
       > Building subPackage ./api/rest/client
       > Building subPackage ./cmd/ipfs-cluster-ctl
       > Building subPackage ./cmd/ipfs-cluster-follow
       > # github.com/cockroachdb/swiss
       > vendor/github.com/cockroachdb/swiss/map.go:286:7: undefined: hashFn
       > vendor/github.com/cockroachdb/swiss/map.go:337:14: undefined: getRuntimeHasher
       > vendor/github.com/cockroachdb/swiss/map.go:338:22: undefined: fastrand64
       > vendor/github.com/cockroachdb/swiss/map.go:600:23: undefined: fastrand64
       > vendor/github.com/cockroachdb/swiss/map.go:649:19: undefined: fastrand64
       > vendor/github.com/cockroachdb/swiss/map.go:670:20: undefined: fastrand64
       > vendor/github.com/cockroachdb/swiss/options.go:30:14: undefined: hashFn
       For full logs, run:
         nix-store -l /nix/store/mdabyq0wkhrm05niy17mqjb93j572s8p-ipfs-cluster-1.1.6.drv
`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 26.11 (Zokor), 26.11.3810.c0e0185d28c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11"`
 - nixpkgs: `/nix/store/9w8xlpqf95blmw9xxydv0j5ccln519ga-nixos-26.11/nixos`


### Notify maintainers

@Luflosi @jglukasik 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609041
