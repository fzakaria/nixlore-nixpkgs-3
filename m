From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: enable local modules discovery
Date: Tue, 18 Dec 2018 14:17:34 +0000
Message-ID: <51901.c448235302@nixpkgs.nixlore.dev>
In-Reply-To: <51901@nixpkgs.nixlore.dev>
References: <51901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51901#issuecomment-448235302
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, one of the greatest strengths of NixPkg is that things tend to "just
work", because the higher level of purity allows us to test more faithfully and
reproduce environments consistently across machines -- so I'm all for changes
that make the out-of-the-box experience more seamless.

In this particular case, though, it appears that the command does not "just
work" for the official examples, either, and fails in this same way:

- https://github.com/spotify/luigi/issues/1321
- https://github.com/spotify/luigi/pull/1662/files
- https://stackoverflow.com/questions/42843544/running-luigi-task-from-cmd-no-module-named-tasks

Given that the upstream docs tell users to set `PYTHONPATH` themselves when
working with local modules and examples, it seems like we should stay consistent
with them? Even if we make no code changes I think we should at least leave a
comment in the luigi/defalt.nix explaining how to load your own user modules.

Coincidentally, I'm working on a very similar PR (#51597), but the contrast
there is that the binary always depends on those modules at runtime, and those
modules are other NixPkgs. (This'll eventually be fixed by #44047.)
