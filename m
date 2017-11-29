From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build zopfli on macos
Date: Wed, 29 Nov 2017 14:52:59 +0000
Message-ID: <32171.c347883984@nixpkgs.nixlore.dev>
In-Reply-To: <32171@nixpkgs.nixlore.dev>
References: <32171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32171#issuecomment-347883984
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the best way to provide a gcc and g++ to the zopfli build that is actually clang? Is there an established technique for this?

```
  postPatch = ''
    substituteInPlace Makefile \
      --replace gcc cc --replace g++ c++
  '';
```
