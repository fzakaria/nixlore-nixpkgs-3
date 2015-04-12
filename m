From: "rahulmutt" <rahulmutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng lens fails to build
Date: Sun, 12 Apr 2015 02:49:48 +0000
Message-ID: <7331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7331
X-GitHub-Login: rahulmutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In attempting to install cabal2nix as

```
nix-env -iA nixpkgs.haskellngPackages.cabal2nix
```

I receieved the following error:

```
installing ‘cabal2nix-20150310’
these derivations will be built:
  /nix/store/wxigzadv9qy6v8p9afkr5jrpay4ir3qm-multiarg-0.30.0.2.tar.gz.drv
  /nix/store/12z66s8r1k8s873wpxik2b0cdwcwp1dq-quickpull-0.4.0.0.tar.gz.drv
  /nix/store/x6cms5c1nzmwm3gpxsc9scn4brwvwhx8-haskell-quickpull-0.4.0.0.drv
  /nix/store/hiq4z4pnhgja1jfwpqyr0mmffwfh8g74-haskell-multiarg-0.30.0.2.drv
  /nix/store/0s7410k68y3mbkd2lqmvbc67f0mfb4ak-haskell-cartel-0.14.2.0.drv
  /nix/store/3mz99sgx774qy3ddv6r0ij0vrrrgfcf5-monad-par-extras-0.3.3.tar.gz.drv
  /nix/store/jnc53kgi5538m2pp394ay5mac7qhkznd-test-framework-th-0.2.4.tar.gz.drv
  /nix/store/ilz6xqbi2yaygiv90njj2kssxdh9gmfj-haskell-test-framework-th-0.2.4.drv
  /nix/store/rhsyg618gdhlpf0c3x2dfai1zwb1b4z9-parallel-3.2.0.6.tar.gz.drv
  /nix/store/phy895n1cm626jx8c46sdhnniy16032j-haskell-parallel-3.2.0.6.drv
  /nix/store/xalf1kkj69spl6bwbbg3hr84bvg319bh-monad-par-0.3.4.7.tar.gz.drv
  /nix/store/yy2xl6x8807vkn3dn5yg303mrrl5rbxf-haskell-monad-par-extras-0.3.3.drv
  /nix/store/66dp5a266fy7yqam93vn4n51ii7gl6xz-haskell-monad-par-0.3.4.7.drv
  /nix/store/6abpcscvih2zgg0j4bywfwr35z02zhhk-reflection-1.5.1.2.tar.gz.drv
  /nix/store/6pih21b41v0xwl3d7rkb85jzqs3pf48h-haskell-hlint-1.9.17.drv
  /nix/store/w9bdligx2220nw3v5hclqv7ga4dmskvh-prettyclass-1.0.0.0.tar.gz.drv
  /nix/store/d3xlmmkzp46mjwva520d2yi1bv9p5qdm-haskell-prettyclass-1.0.0.0.drv
  /nix/store/hgbgp9pc6bnn1hiiq1s085jmqs3f6z38-haskell-reflection-1.5.1.2.drv
  /nix/store/dafdv8kp543gy8wy7l79q1vab8z6r9r1-simple-reflect-0.3.2.tar.gz.drv
  /nix/store/pwhnjcqcm2136dpz3bidfvj97jjg99g0-haskell-simple-reflect-0.3.2.drv
  /nix/store/xm19hj4i50l3c40p11ljgpx6bm3c0z20-lens.cabal.drv
  /nix/store/s8a30pwy71fqzsfqrl8bsv67lvkcvqd5-haskell-lens-4.7.drv
  /nix/store/7b9yns2x2nyvm4133rg76725qap68q04-cabal2nix-20150310.drv
building path(s) ‘/nix/store/jajagqi8sq7rgz2qdlijkgln0mvzc1y6-lens.cabal’

trying http://hackage.haskell.org/package/lens-4.7/lens.cabal
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 14484    0 14484    0     0   155k      0 --:--:-- --:--:-- --:--:--  157k
output path ‘/nix/store/jajagqi8sq7rgz2qdlijkgln0mvzc1y6-lens.cabal’ should have sha256 hash ‘0xaprn01zc22h6lgipdifb0r5s7dkc3rpffhrmpj4j6kkixx74d9’, instead has ‘1cbw7p9daamg5c8y98lwgi25dqxxkgj1jgd2m8h81p2lq743dx5v’
cannot build derivation ‘/nix/store/s8a30pwy71fqzsfqrl8bsv67lvkcvqd5-haskell-lens-4.7.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/sd7imssbw6lpyv5vj0xmc7flbfvpn6qg-monad-par-0.3.4.7.tar.gz’
killing process 20632
cannot build derivation ‘/nix/store/7b9yns2x2nyvm4133rg76725qap68q04-cabal2nix-20150310.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/7b9yns2x2nyvm4133rg76725qap68q04-cabal2nix-20150310.drv’ failed
```

Since yesterday I have downloaded and installed almost 500 haskell packages from the haskellngPackage set and the process was smooth. This issue with the lens library was the only hitch.

```
> nix-env --version
nix-env (Nix) 1.9pre4074_e659978
> grep -oP "name = \".*?\"" ~/.nix-defexpr/channels/manifest.nix
name = "nixpkgs-15.05pre59184.e07ea5c"
```

This error seems like something I can fix by modifying the sha256 parameter in the right nix file. I tracked down the lens nix expression in hackage-packages.nix but the hashes have no resemblance to the hashes given in the output above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7331
