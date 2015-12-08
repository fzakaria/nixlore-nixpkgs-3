From: "eliask" <eliask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] FreeBSD support
Date: Tue, 08 Dec 2015 20:25:37 +0000
Message-ID: <10816.c163007022@nixpkgs.nixlore.dev>
In-Reply-To: <10816@nixpkgs.nixlore.dev>
References: <10816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10816#issuecomment-163007022
X-GitHub-Login: eliask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested building some stuff on FreeBSD 11.0-CURRENT and can attest that the workaround for m4 is also required for it (clang 3.7.0).

In 11.0-CURRENT and m4, make check only fails for test 189 (but not for 084 as with FreeBSD 10).
I tested this with the package from the ports tree too and got the same result, so clearly this is not specific to the Nix package.
