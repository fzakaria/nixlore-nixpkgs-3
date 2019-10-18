From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd confinement tries to create /usr directory and logs an error
Date: Fri, 18 Oct 2019 20:25:26 +0000
Message-ID: <64392.c543926643@nixpkgs.nixlore.dev>
In-Reply-To: <64392@nixpkgs.nixlore.dev>
References: <64392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64392#issuecomment-543926643
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I noticed that quirk already and wrote about that in the [commit message](https://github.com/NixOS/nixpkgs/pull/57519/commits/ac64ce994509aaad8c5b55254595a5f989ba24e9).

@arianvp: Yes, as you already noted, I think we should patch that in our systemd fork.

As for `/usr/bin/env`... I'm not in favour of this, because for most services there are no unpatched shebangs in scripts and for the rare cases where it isn't the case, one can still use `BindReadOnlyPaths`.
