From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Mon, 16 Feb 2015 14:25:01 +0000
Message-ID: <6234.c74515243@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-74515243
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup io.js still uses `NODE_PATH`.

Looks like there's a strange error during the Travis build:

```
trying http://registry.npmjs.org/hosted-git-info/-/hosted-git-info-1.5.3.tgz
curl: (22) The requested URL returned error: 400 Bad Request
error: cannot download hosted-git-info-1.5.3.tgz from any mirror
cannot build derivation ‘/nix/store/4vljw7w6xhbysl4h2ns4ny4zx91zcf4x-node-hosted-git-info-1.5.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/i1i35q3r27vj9j8v1dwi9wiraw52zg6f-node-hosted-git-info-1.5.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6ip4g5gfcj5gsqyndm3h4z0x6qan0pkg-node-npm-package-arg-3.0.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/78pz9zxrmv1prbhfhni24ssgwhyw72c7-node-npm-package-arg-3.0.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1b8j22fmn7h37hrh54l01509m34wjh5r-node-npm-registry-client-6.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dnllnjwvvsj5m8v5fpjpfq8lm349qrfs-node-npm-registry-client-6.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/bq8lx0r49rb0dz34r631984akp89ybsn-bin-npm-2.4.1.drv’: 1 dependencies couldn't be built
```

I'll dig this tonight, but at first sight I don't get why io.js would make a Bad Request to npm URL.
