From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to clone private repos at evaluation time?
Date: Fri, 13 Jul 2018 17:32:58 +0000
Message-ID: <42608.c404901265@nixpkgs.nixlore.dev>
In-Reply-To: <42608@nixpkgs.nixlore.dev>
References: <42608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42608#issuecomment-404901265
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai 

> What's that cache directory doing

I believe this is used when you do e.g. `NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/2c07921cff84dfb0b9e0f6c2d10ee2bfee6a85ac.tar.gz nix-build ...`, it uses that cache directory to place the unpacked `.tar.gz` nixpkgs tree in there.

> does this ensure we are not storing secrets into world readable `/nix/store`?

No, this approach assumes full trust in the local machine.
