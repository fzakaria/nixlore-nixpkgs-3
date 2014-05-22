From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix mkpasswd: use the git repository
Date: Thu, 22 May 2014 10:10:33 +0000
Message-ID: <2673.c43869839@nixpkgs.nixlore.dev>
In-Reply-To: <2673@nixpkgs.nixlore.dev>
References: <2673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2673#issuecomment-43869839
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting is fine, but in the meantime I've added the whois tarball to the tarballs mirror, so it should now work:

```
$ nix-build -A mkpasswd.src
these derivations will be built:
  /nix/store/ysgg68pnslv6iq60m36xmpwwgw1w4h19-whois_5.1.1.tar.xz.drv
building path(s) `/nix/store/1iphd9dcnb4ddigh1vln2hbxy56y0s82-whois_5.1.1.tar.xz'

trying http://tarballs.nixos.org/sha256/0i06a9mb9qcq272782mg6dffv3k7bqkw4cdr31yrc0s6jqylryv9
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 73832  100 73832    0     0   677k      0 --:--:-- --:--:-- --:--:--  680k
/nix/store/1iphd9dcnb4ddigh1vln2hbxy56y0s82-whois_5.1.1.tar.xz
```
