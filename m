From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.semigroups missing build dependencies
Date: Mon, 27 Jun 2016 14:34:05 +0000
Message-ID: <16542.c228763546@nixpkgs.nixlore.dev>
In-Reply-To: <16542@nixpkgs.nixlore.dev>
References: <16542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16542#issuecomment-228763546
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah -- that makes sense, but doesn't solve my problem. In this case I am building with `ghcjs-0.2.0` which has not yet been updated to GHC 8.x. I updated the build output above to include more context. 

I see that in `configuration-ghc-7.8.x` there is a line:

```
semigroups = addBuildDepend super.semigroups self.nats;
```

Do we need to update all the `configure-ghc-7.*.*.nix` files to manually add the dependencies back in?
