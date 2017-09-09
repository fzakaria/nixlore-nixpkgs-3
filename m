From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Sat, 09 Sep 2017 23:19:37 +0000
Message-ID: <28910.c328309183@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-328309183
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an author of `osmctools` expression I want to note that at least some
of those uses are legit.

I agree that adding `fixupPhase` there (or pretty much to any expression
lacking it) wouldn't hurt.

But I think that explicitly disabling all the phases when you don't want
them is a pain in the ass (and would require a lot of maintenance when
stdenv adds a phase).

I'd prefer a solution where hooks and `fixupPhase` are not "phases" but
some special things you are not supposed to touch. To me they seem to be
more of "prePhases" and "postPhases" things than "phases".
