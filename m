From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-sodium: init at 0.6.0
Date: Wed, 20 Nov 2019 14:10:30 +0000
Message-ID: <73713.c556019135@nixpkgs.nixlore.dev>
In-Reply-To: <73713@nixpkgs.nixlore.dev>
References: <73713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73713#issuecomment-556019135
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May you have a look at the build failure on darwin? It’s probably related to hardening, that you may disable on that platform (see: https://nixos.org/nixpkgs/manual/#sec-hardening-in-nixpkgs). Maybe something like:

~~~
hardeningDisable = stdenv.lib.optional stdenv.isDarwin "strictoverflow";
~~~
