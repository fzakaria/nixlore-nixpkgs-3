From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/manual: clarify declarative packages section
Date: Tue, 26 Mar 2019 23:50:19 +0000
Message-ID: <57617.c476899656@nixpkgs.nixlore.dev>
In-Reply-To: <57617@nixpkgs.nixlore.dev>
References: <57617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57617#issuecomment-476899656
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the nixos channel owned by root? This would seem to imply that there is a nixos channel not owned by root. What's the story here?

It's possible to define `nixos` channel in user's channels. It can be used by `nixos-rebuild build`, but won't be used by `nixos-rebuild switch`, because you call usually `sudo nixos-rebuild switch`, thus root's channel is active.

as for variable thing: I really really wish we had documentation with ability to add comments in-place to each section. Like Google Docs annotations, or Mercurial book (which has comments to each paragraph).

> Let me know if I read this right: 

correct! 

> I'm thinking readers will interpret the word "variable" as the meaning of "variable" in the procedural programming paradigm (stored value), rather than the functional paradigm ("let" binding).

That depends on reader. I like to think about let-bindings as immutable variables, because you can reassign them whenever you want. But I also like your suggestion.
