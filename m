From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildStackProject in nix-build
Date: Thu, 05 Oct 2017 08:35:11 +0000
Message-ID: <30072.r67303540@nixpkgs.nixlore.dev>
In-Reply-To: <30072@nixpkgs.nixlore.dev>
References: <30072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30072#pullrequestreview-67303540
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether this change is good to have or not since I don't this code myself. I'll defer to other people's judgement. One comment I have:

> If we ever create a top level package in all-packages using this, would we not want that cached?

We cannot compile Nix packages with stack, because stack cannot ensure a deterministic build outcome. Also, it needs all kinds of crazy network access to download its databases, etc. It might be possible work work around these issues somehow, but personally I just don't see the point because stack is fundamentally a *developers tool*, i.e. the features  it provides are not important or even harmful in the context of Nix.
