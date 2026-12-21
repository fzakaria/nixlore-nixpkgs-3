From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 21 Dec 2026 15:10:24 +0000
Message-ID: <602306.c7916698870@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7916698870
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for your reviews, and sorry for my last message (my agent went wild 😵). I pushed some changes. Regarding your comments:

I agree with https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7895339426.

I half-agree with https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7894662730. We can wait for OpenSSH to push a new release, or we can merge this safer alternative and, later, add yet another one. If, as suspected, ed25519 gets broken soon, still the mldsa44-ed25519 hybrid will provide a safer fallback than any non-PQC-only algorithm (because of the mldsa44 part). If a new OpenSSH release happens before NixOS 26.05, then indeed I'd remove mldsa44-ed25519 and replace it, so folks running stable NixOS only see a single change. However I'm open to waiting if that's what you still prefer.

> Related, btw: https://github.com/NixOS/nixpkgs/pull/598101

I changed that to a P-521 curve. It's a stronger default, so now that we add it, better do it right, don't you think?

As a side note, the `ssh-audit` module fails with:

> [fail] using elliptic curves that are suspected as being backdoored by the NSA

However, that's no longer true:
- https://www.johndcook.com/blog/2026/12/03/the-rehabilitation-of-a-curve/
- https://github.com/jtesta/ssh-audit/commit/471930e1fb7f0d911e0033f9df28f3a4aee5854d

It is already broken in master and it will be fixed automatically when a new release happens and lands in Nixpkgs. I guess the fix is out of scope from this PR.
