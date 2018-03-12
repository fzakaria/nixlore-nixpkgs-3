From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Mon, 12 Mar 2018 21:11:15 +0000
Message-ID: <36881.c372463907@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372463907
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can copy-paste the OP into an RFC, but what is the point? It is a running code you can test already. No work except testing this needs to be done, really. I did all of it already. There's no real downsides to merging this (see the OP). And there's also not much of any kind of "design" involved anywhere. All this does, really, is it just replaces the `pa_context_connect` call of `libpulse` with a stub that always returns errors and stubs out some other PA functions that are needed to actually get apps to making that call. The whole thing is trivial, it's just PA API is enormous and under-specified and many things fail to use it correctly. Hence it took me awhile to get to this state.
