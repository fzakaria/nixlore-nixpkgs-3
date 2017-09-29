From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 29 Sep 2017 13:29:08 +0000
Message-ID: <27319.c333126314@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-333126314
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existence of an `overrideScope` attribute that creates a complete, modified copy of the package set for the context of the given attribute may have been a mistake in the first place. One might very well argue that this method should exists only for the package set, but not for every package inside of it. It's my understanding that this interpretation is also in-line with the way overlays work.

Anyhow, technical discussion of this issue probably belongs into an RFC, not into a pull request -- unless someone feels like spending a lot of effort creating a PR that (a) works, (b) does not affect performance nor memory requirements, (c) is well documented, and (d) works out of the box without breaking evaluation of existing code.
