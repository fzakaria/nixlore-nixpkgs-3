From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyopenssl: Disable some tests, for libressl support.
Date: Wed, 05 Sep 2018 20:14:55 +0000
Message-ID: <46072.c418866352@nixpkgs.nixlore.dev>
In-Reply-To: <46072@nixpkgs.nixlore.dev>
References: <46072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46072#issuecomment-418866352
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, interesting. What would you recommend: should I make the derivation accept `libressl` as well, and do a literal `!=` comparison between the `openssl` and `libressl` attributes?

I would do `lib.hasPrefix "libressl" openssl.meta.name` (`meta.name` is a clean version of `.name` that stays constant under cross compilation).
