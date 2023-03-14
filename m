From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Tue, 14 Mar 2023 22:09:17 +0000
Message-ID: <78449.c1468906553@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-1468906553
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a go, and the result is not super pretty, but it at least builds and produces a working anki binary on my machine. My WIP attempt is over here: #221229
I still intend to do a little more polish, but I think that it's not too far off.

I did intentionally avoid the whole `pyoxidizer` thing since NixOS doesn't really need any help bundling a python interpreter with a package correctly and reproducibly, but that does mean we're using a slightly different build process from than official upstream releases.

Upstream is using `pyoxidizer` to effectively embed a python interpreter and their code in a thick binary, and shipping that.
We're building a python wheel, and then using nixpkgs buildPythonApplication to run that wheel.
I don't think that should matter, but I may also have to do a little more digging there to confirm it.

Anyway, I just wanted to leave a note that I had some progress here, and I'm optimistic we might get an updated anki yet :grin:
