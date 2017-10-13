From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-xmpp: init at 2017-08-30
Date: Fri, 13 Oct 2017 11:50:51 +0000
Message-ID: <30367.c336430197@nixpkgs.nixlore.dev>
In-Reply-To: <30367@nixpkgs.nixlore.dev>
References: <30367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30367#issuecomment-336430197
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can anyone give me some advice how to proceed here?

To answer your question for reference, I think it's reasonable to set it to `stdenv.lib.licenses.unfree`. (I made a PR to put this instruction in CONTRIBUTING.md: https://github.com/NixOS/nixpkgs/pull/29668.)

I'm no lawyer, but it seems safer to assume by default we have no rights if they haven't been explicitly given to us. However, in such a case, I'm not sure if we'd be able to build from source (i.e. use `fetchFromGitHub` and friends), because I think that would mean we distribute their software via hydra/binary cache, which we don't have the right to do if we assume we have no rights. So upstream would have to supply us with pre-built binaries or something for us to download (unless their license is nonfree but redistributable, but in that case a license has been given to us so it isn't relevant to the question).

A lot of the times though, if upstream has made the source code publicly available, then they usually are okay with people using/redistributing etc. their software, they probably just forgot to 'formally' declare it. So it might be worth asking upstream somehow if that is indeed the case or not, and to add some free software license to their source code if it is.
