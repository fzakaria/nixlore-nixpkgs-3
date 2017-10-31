From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages still refer to the old npm2nix generated package set
Date: Tue, 31 Oct 2017 19:28:22 +0000
Message-ID: <31032.c340880595@nixpkgs.nixlore.dev>
In-Reply-To: <31032@nixpkgs.nixlore.dev>
References: <31032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31032#issuecomment-340880595
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude I made a commit in my own personal Nixpkgs fork: https://github.com/svanderburg/nixpkgs/commit/fc461301362828199d4d17c6e491d0735b14c7e9

I just realized that I (by accident) implemented this commit on top of a very old master revision, so I probably need to redo it.

Anyway, replicating the changes is quite simple:

* add socket.io to `pkgs/development/node-packages/node-packages-v6.json`
* regenerate the Nix expressions: `node2nix -6 -i node-packages-v6.json -o node-packages-v6.nix -c composition-v6.nix`
* update the `ghcjsNodePkgs` function parameter (as can be seen in my commit)

Then I think it should work, but this requires some validation from you.
