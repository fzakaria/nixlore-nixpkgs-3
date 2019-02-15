From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "shellFor: Don't suck in src to compare to deps. [Fixes #51079]"
Date: Fri, 15 Feb 2019 21:54:36 +0000
Message-ID: <55822.c464216037@nixpkgs.nixlore.dev>
In-Reply-To: <55822@nixpkgs.nixlore.dev>
References: <55822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55822#issuecomment-464216037
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are some Haskell derivations somewhere (no idea where) that aren't keeping their `override`. Probably using `overrideAttrs` or something? Then some other Haskell derivation depends on one without an `override`. Its `env` therefore tries to use such a derivation as a Haskell build input, but it has no `override` attribute for `nullSrc`.

The trouble is tracking down which derivations are responsible, because it's not showing up in the stack trace :/
