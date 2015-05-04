From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 08:19:49 +0000
Message-ID: <7681.c98627881@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98627881
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem I can see now is with the bootstrap tools themselves. This
seems to work without problem during the full rebuild it causes.

On Mon, May 4, 2015, 1:12 AM Vladimír Čunát notifications@github.com
wrote:

> Hmm, making the propagated dependencies more precise, perhaps. But it's
> another departure from the usual behavior, so we might hit some new bugs in
> packages (their configure+build systems).
> 
> I expect we may have to be careful about what these things do during
> stdenv bootstrapping. Off the top of my head, I don't see any other case
> where we might want to "change dependencies" in a similar way (and
> replaceDependency should be fine with this).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98624634.
