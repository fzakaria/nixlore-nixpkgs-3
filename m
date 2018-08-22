From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Wed, 22 Aug 2018 13:27:22 +0000
Message-ID: <40826.c415031192@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-415031192
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect` , 7c5fd6801bc2fc6fdfe70797945167478695f18a (this PR) made `./share/texmv-var` empty in the `texlive.combined` packages. But that commit doesn't change how we build the combined packages, so maybe there was an upstream change that we need to adapt to (or, less likely, an upstream bug).
