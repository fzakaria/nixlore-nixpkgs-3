From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Sat, 29 Oct 2016 10:14:44 +0000
Message-ID: <19965.c257083337@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-257083337
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat i would still say that the core issue is that openssl-bin which in itself is just 3MB introduces a 48MB dependency via perl because of that `c_rehash` script- regardless of whether nodejs needs openssl or not. The same obviously applies for anything else using `openssl-bin`.
