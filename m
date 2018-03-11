From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: generalize binary test checkbox
Date: Sun, 11 Mar 2018 10:30:34 +0000
Message-ID: <36786.c372104846@nixpkgs.nixlore.dev>
In-Reply-To: <36786@nixpkgs.nixlore.dev>
References: <36786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36786#issuecomment-372104846
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I made my point clear enough, hence another try:

I've been bothered by this item on the checklist for some time now, whenever I patch the derivation of a library (lately several python packages), I also check this item when I loaded the module into a REPL and confirmed that the main API is still functional and *no* executable in `./result/bin` was available. I submitted a simple patch to show what I'd like to change and start a discussion about this to see whether or not I'm the only one.

> Testing libraries may be much harder, so the scope really is `/bin`. In that case, replace "binaries" with "executables"?

ACK. My main point was that the phrasing might be confusing in case of a lib-only derivation.
How do you fell with adding to separate points (tested executables, tested build outputs (e.g. libraries, properly built man pages, ...))?

> Should we open an issue to collect ideas about codification of that and the related guidelines

:+1: I think finding a suitable solution everyone is happy with might even reduce the amount of breackage because of insufficient testing :-)
