From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Sun, 12 Nov 2017 04:59:56 +0000
Message-ID: <31392.c343713791@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343713791
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that just autoreconf might be more discoverable. If you support the rename, I'd like to open a PR.

I don't know… `autoreconfHook` is easier to grep and it stands out more. The other autotools hook is called `updateAutotoolsGnuConfigScriptsHook`.

> This means that the vast majority of Linux users get autoreconfed version of this package, probably in 95%+ percentile.

I've checked Gentoo and Fedora, they have added it for their patches. This serves as an argument both for adding autoreconf when necessary, and for keeping it forever to ease the patching by the end users.

> I'll take your word for it :-)

So we have reached an agreement :)

> Nevertheless, it seems to me that this discussion could benefit from a broader audience than the one of this PR. Maybe a seperate PR that adds proper documentation for guidelines about autotools based projects?

If @yegortimoshenko submits a PR with autoreconf hooks, that issue may serve for discussion (but I'm already fine with his idea).
