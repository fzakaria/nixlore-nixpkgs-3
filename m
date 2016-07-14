From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samsung cups drivers fail to build due tu cups/gcc package changes (multiple outputs)
Date: Thu, 14 Jul 2016 12:03:23 +0000
Message-ID: <16238.c232646291@nixpkgs.nixlore.dev>
In-Reply-To: <16238@nixpkgs.nixlore.dev>
References: <16238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16238#issuecomment-232646291
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue and almost completely rewrote the nix expression. Anyway, the scanner part is still pending by my side, so I will not do a PR in the near future. Perhaps @nckx could update the package.

Try the following:

```
ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
```
