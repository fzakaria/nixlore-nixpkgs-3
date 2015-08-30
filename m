From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] Collection of core package updates with breaking changes
Date: Sun, 30 Aug 2015 20:34:23 +0000
Message-ID: <9543.c136183314@nixpkgs.nixlore.dev>
In-Reply-To: <9543@nixpkgs.nixlore.dev>
References: <9543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9543#issuecomment-136183314
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah maybe we do that, but unfortunately an override like that might break
things which expect 99 or 11. Can we make the override conditional, only if
a std flag isn't passed?

On Sun, Aug 30, 2015, 00:06 Vladimír Čunát notifications@github.com wrote:

> gcc5 which sets the c and c++ standard to c11 and c++11 by default up from
> 89
> 
> I wonder if it's easier to override this in stdenv so that the default
> standard remains as before. It might take some time before upstream adapts
> to this behavior.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9543#issuecomment-136094089.
