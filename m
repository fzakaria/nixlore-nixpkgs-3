From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docbook2x tarball (dated March 2007) suddenly changes hash
Date: Thu, 16 Jul 2015 19:20:09 +0000
Message-ID: <8861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8861
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Citing `nixpkgs://pkgs/tools/typesetting/docbook2x/default.nix`:

```
  name = "docbook2X-0.8.8";
  src = fetchurl {
    url = "mirror://sourceforge/docbook2x/${name}.tar.gz";
    sha256 = "0ifwzk99rzjws0ixzimbvs83x6cxqk1xzmg84wa1p7bs6rypaxs0";
  };
```

..however:

```
building path(s) ‘/nix/store/0xs59grdbgz7z2ci2ff4yfwb6jha1qaa-docbook2X-0.8.8.tar.gz’
output path ‘/nix/store/0xs59grdbgz7z2ci2ff4yfwb6jha1qaa-docbook2X-0.8.8.tar.gz’ should have sha256 hash ‘0ifwzk99rzjws0ixzimbvs83x6cxqk1xzmg84wa1p7bs6rypaxs0’, instead has ‘08c84k8c3plqdrkp8346px3anhnjfi11pxxrn6l7h25mpj5lp2l1’
cannot build derivation ‘/nix/store/3jrig2dgq3cxklaiyh0cgdasah1lrrxn-docbook2X-0.8.8.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/gnr0mm334sq518a50hi8di5nlxr6z571-doctest-0.10.1.tar.gz’
cannot build derivation ‘/nix/store/nw6aswwvvd9dwff42zqh85il20wcgj4g-git-2.4.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nw6aswwvvd9dwff42zqh85il20wcgj4g-git-2.4.5.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8861
