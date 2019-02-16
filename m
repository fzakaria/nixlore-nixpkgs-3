From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Sat, 16 Feb 2019 04:01:56 +0000
Message-ID: <53834.c464283779@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-464283779
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the change I showed above for the `rebar3-release.nix` file, I have renamed `checkouts` to `beamDeps` to make it more understandable what it actually is. I'm also skipping the `_checkouts` directory and directly linking into the `_build` directory.

I am also trying to come up with a different name than `rebar3Relx`. My hesitation with that name is that `relx` is a specific tool to build releases. But that derivation also can build escripts. It is not immediately apparent based on the name that it does so. Unfortunately `rebar3Release` suffers from a similar issue because a release is a specific distribution type and an escript is different.

Does anyone have any thoughts on what it could be named that is not ambiguous in what it does? I just want to finalize the naming before releasing an initial version of my tool.
