From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.txtorcon: 18.0.2 -> 18.3.0
Date: Mon, 22 Oct 2018 11:30:58 +0000
Message-ID: <47670.c431808590@nixpkgs.nixlore.dev>
In-Reply-To: <47670@nixpkgs.nixlore.dev>
References: <47670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47670#issuecomment-431808590
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `nox-review pr 47670` so it merges the PR on top of master if I'm not mistaken.
It was on a nixos-18.09-small x64 system. I'll retry from a 18.09 demo VM.

EDIT: getting the same error on the VM.

But actually this is not related to your changes...
This is `autobahn-18.8.2` failing on Hydra too : [Python2](https://hydra.nixos.org/build/83151646) / [Python3](https://hydra.nixos.org/build/83162057)

So cc @FRidh we're hitting a failure after 7e3a047cb85fb04667198ef26351a78d6f41a218
It needs txaio>=18.8.1
