From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php build with libressl 2.5
Date: Wed, 10 May 2017 23:53:35 +0000
Message-ID: <25064.c300644199@nixpkgs.nixlore.dev>
In-Reply-To: <25064@nixpkgs.nixlore.dev>
References: <25064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25064#issuecomment-300644199
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be done by using the [`override` function](http://nixos.org/nixpkgs/manual/#sec-pkg-override):

```
php.override { openssl = pkgs.libressl; }
```

Note that this will trigger a source build.
