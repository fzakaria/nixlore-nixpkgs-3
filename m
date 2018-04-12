From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: apply platform config to cross system
Date: Thu, 12 Apr 2018 16:49:19 +0000
Message-ID: <38818.c380872294@nixpkgs.nixlore.dev>
In-Reply-To: <38818@nixpkgs.nixlore.dev>
References: <38818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38818#issuecomment-380872294
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems massively verbose and non-obvious to figure out.

The PR or my proposal.

> I guess the real problem is that this new `hostPlatform` et al stuff were added separately to the existing `platform` stuff.

The `*System` stuff is intentionally separate from the `*Platform` stuff; the former determines the latter and only the former is ever nullable. I could use the same names though, but I think its important to understand it separate. Also keep in mind while `system`, `platform`, and `crossSystem` are older, I reimplemented everything long ago anyways.

> They should really be merged together with 

Separately, `platform` and `system`, with *exactly* the same structure, are fields in all of `localSystem`, `crossSystem`. `buildPlaform`, `hostPlatform`, and `targetPlatform`.

> the non-optimal layering violations removed from the existing `platform`.

Agreed.

-------

@dezgeg I pinged you in IRC but we should really sync up in real time to go over all this stuff and document it. I am a single point of failure today because I rewrote all that stuff a year ago, and I do not want to be that.
