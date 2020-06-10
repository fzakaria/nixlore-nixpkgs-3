From: "rihardsk" <rihardsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs fails: Expected a type, but Hyperlink has kind * -> *
Date: Wed, 10 Jun 2020 20:01:35 +0000
Message-ID: <84563.c642226919@nixpkgs.nixlore.dev>
In-Reply-To: <84563@nixpkgs.nixlore.dev>
References: <84563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84563#issuecomment-642226919
X-GitHub-Login: rihardsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this as well. Found out that `ghcjs` builds fine on the `release-20.03` branch (commit 8946799 currently). Hydra builds for it can be found here:

https://hydra.nixos.org/job/nixpkgs/staging-20.03/haskell.compiler.ghcjs86.x86_64-linux

Interestingly, neither of the commits on `master` that @cdepillabout pointed out - `1caac6` (the last successful one) and `4dfb63` (the first failing one) - are ancestors of `release-20.03`:

```sh
$ git merge-base --is-ancestor 1caac6 release-20.03 && echo is ancestor || echo not an ancestor
not an ancestor

$ git merge-base --is-ancestor 4dfb63 release-20.03 && echo is ancestor || echo not an ancestor
not an ancestor
```

I guess that means that `release-20.03` contains some older packages. The version number of ghcjs is the same as in `master`, though - 8.6.0.1.
