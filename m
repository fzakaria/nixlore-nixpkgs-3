From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs error (infinite recursion) with libressl override
Date: Tue, 15 Aug 2017 17:37:40 +0000
Message-ID: <28302.c322535585@nixpkgs.nixlore.dev>
In-Reply-To: <28302@nixpkgs.nixlore.dev>
References: <28302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28302#issuecomment-322535585
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure if it's right, but I added:
```
libressl = pkgs.libressl.override { fetchurl = pkgs.fetchurlBoot; };
```
after the override I showed above, and the error output has not changed :/
