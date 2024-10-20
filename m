From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `-fstack-clash-protection` hardening (and enable by default?)
Date: Sun, 20 Oct 2024 10:32:38 +0000
Message-ID: <53753.c2424828446@nixpkgs.nixlore.dev>
In-Reply-To: <53753@nixpkgs.nixlore.dev>
References: <53753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53753#issuecomment-2424828446
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ the impact is probably quite minimal among core packages. I'm guessing this from the fact that we disable it for `wine`, which implies that people have built `wine` on a stdenv with stack clash protection enabled (perhaps via `pkgsExtraHardening`), and `wine` has an absurd dependency footprint. So I would guess all those dependencies build successfully with protection enabled (or have exceptions).

As for leaf-y packages, I can't say - it's generally difficult to say anything about that until we just try it.

Though I will say that I tend not to introduce a hardening flag and enable it by default in one NixOS release, so I'd only suggest enabling it by default after november.
