From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't seem to work with recent Hydra / restricted eval mode
Date: Wed, 28 Feb 2018 02:56:38 +0000
Message-ID: <35207.c369104666@nixpkgs.nixlore.dev>
In-Reply-To: <35207@nixpkgs.nixlore.dev>
References: <35207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35207#issuecomment-369104666
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy My hydra UI says: *Hydra 2017-11-21 (using nix-2.0pre5968_a6c0b773).*

So I think that's not the official release. But it does appear to have the commit you referenced as an ancestor:

```bash
$ git clone git@github.com:NixOS/nix
$ cd nix
$ (git merge-base --is-ancestor 43f8ef73 a6c0b773 && echo yes) || echo no
yes
```

So it should have that commit.
