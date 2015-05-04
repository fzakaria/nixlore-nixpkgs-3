From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 04 May 2015 07:46:45 +0000
Message-ID: <7659.c98613861@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-98613861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do `nix-env -iA nixpkgs.pkgs.foo` (I just tried). And the first `nixpkgs` bit comes only from the name **you** give locally to the channel. On one machine, for example, I have `p` instead:

```
$ nix-channel --list
p http://nixos.org/channels/nixpkgs-unstable
```

There's a difference independent of this issue: different jobs must succeed in order for a channel to be updated by Hydra.
