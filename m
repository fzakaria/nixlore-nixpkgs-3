From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Sat, 27 Jun 2015 04:25:16 +0000
Message-ID: <8363.c115956497@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-115956497
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should pass in `lib` and redefine `fetch` as follows:
```
  fetch = { file, sha256 }:
    let drv = import <nix/fetchurl.nix> {
      url = "https://dl.dropboxusercontent.com/u/2857322/${file}";
      inherit sha256;
      executable = true;
    };
    in lib.overrideDerivation drv (oldAttrs: {
      __noChroot = true;
    });
```
When first building the stdenv, one could then use `build-use-chroot = relaxed`, instead of `build-use-chroot = true`.

Still investigating the other issues.
