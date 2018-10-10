From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase Virtualbox disk image size
Date: Wed, 10 Oct 2018 18:58:46 +0000
Message-ID: <46649.c428691481@nixpkgs.nixlore.dev>
In-Reply-To: <46649@nixpkgs.nixlore.dev>
References: <46649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46649#issuecomment-428691481
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set max-silent-time to reproduce this. For instance:
```
nix-build -A ova '<nixpkgs/nixos/release.nix>' --option max-silent-time 7200
```
It actually looks like it is able to make the .vdmk file. It just fails somewhere else down the line. Perhaps there's a verbose option to one of these commands that will solve it?
