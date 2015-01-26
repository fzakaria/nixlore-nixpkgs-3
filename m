From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix for cross-compiling
Date: Mon, 26 Jan 2015 21:18:34 +0000
Message-ID: <5977.c71540210@nixpkgs.nixlore.dev>
In-Reply-To: <5977@nixpkgs.nixlore.dev>
References: <5977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5977#issuecomment-71540210
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok then... The dependency is that each implements a part of cross compile
setup but indeed changing it would be moving the dependency elsewhere. +1

On Mon, Jan 26, 2015, 9:38 PM Ambroz Bizjak notifications@github.com
wrote:

> I think it's fine to do the conditional setting as is. They don't depend
> on each other (note that crossConfig is set by the derivation wrapper). If
> we did the set-and-override, _then_ there would be a dependency and
> assumption of order :)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5977#issuecomment-71533514.
