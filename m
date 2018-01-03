From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 03 Jan 2018 13:47:41 +0000
Message-ID: <33057.c355015502@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355015502
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's holding it up is that it adds complexity, requires a Nix change and adds a semantically dubious/unclear `meta.evaluates` attribute.

BTW, the motivation for this change is "I want to have #32424 reverted by #33006 because of the bug uncovered in the discussion of #33006." Then when I click on #32424 it leads me to "A rebase and a partial rewrite of #14860 which I can't reopen for some reason that implements #9306 (finally!)." It would be better to summarize those issues in the motivation...
