From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: apply platform config to cross system
Date: Thu, 12 Apr 2018 13:04:39 +0000
Message-ID: <38818.c380797786@nixpkgs.nixlore.dev>
In-Reply-To: <38818@nixpkgs.nixlore.dev>
References: <38818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38818#issuecomment-380797786
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems massively verbose and non-obvious to figure out.

I guess the real problem is that this new `hostPlatform` et al stuff were added separately to the existing `platform` stuff. They should really be merged together with the non-optimal layering violations removed from the existing `platform`.

BTW don't this `localSystem` and the like mostly just set `hostPlatform` in nixpkgs? Why is it called "system" in one place and "platform" in others?
