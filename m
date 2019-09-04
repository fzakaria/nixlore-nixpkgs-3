From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Wed, 04 Sep 2019 00:55:00 +0000
Message-ID: <68020.c527695078@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#issuecomment-527695078
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this break all of the current URLs that refer to the anchors on the single page?

Yes, as it is. I *think* we could work out a solution, literally thinking of it as I type.

 1. Prepare an index of anchors (they should still be named the same)
 1. On index.html, at load, cross-reference anchor with index, redirect.

The main issue there could be is history hijacking. It *may* be possible to do something tricky with html5 history, and window.reload, to overwrite the one entry.

###### Tasks

 * [x] Implement JS for redirection on index
 * [x] Implement anchors index
