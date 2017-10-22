From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Sun, 22 Oct 2017 21:17:54 +0000
Message-ID: <28376.c338509868@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#issuecomment-338509868
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus Actually we were already building the apps even when it wasn't wanted. See the builds history of `libnghttp2` (ie nghttp2.lib) on Hydra. The _--enable-apps_ configure option is automatic as long as openssl, libev, zlib and c-ares are in scope.

Moreover there is a confusion between nghttp2 the C library and nghttp2 apps suite. Trying to build both from one multi-outputs derivation just nurture that confusion.
Examples right in the nixpkgs tree are curl and apache : they use the full nghttp2 derivation as build inputs when they really need the lib alone... As a result, one will pull all nghttp2 apps when installing `curlFull` or `apache`. Which is an issue.

I agree with @vcunat that two different derivations would be much better.
We would need 
1. a stable `libnghttp2` that curl (and thus `fetchurl`) or apache could rely upon ;
2. a separate `nghttp2` derivation for {h2load, nghttp, nghttpd, nghttpx} and we would be able to scope systemd or python or anything into this derivation, opening the road for a nghttpx service module.

FWIW Debian/Ubuntu/Arch/FreeBSD provides lib and apps as separate packages.

I'm willing to work on that and come back with a proper PR in time for 18.03.
