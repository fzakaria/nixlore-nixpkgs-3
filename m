From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: start on tty7 possibly fixing reload switch
Date: Fri, 11 Oct 2019 18:05:28 +0000
Message-ID: <70357.c541166290@nixpkgs.nixlore.dev>
In-Reply-To: <70357@nixpkgs.nixlore.dev>
References: <70357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70357#issuecomment-541166290
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice :) (should've looked into testing in a VM instead of killing my session a bunch of times though :laughing:)

I did try out just removing the `getty@tty1` stuff in gdm.nix, without changing which tty gdm starts, and that also seemed to do the trick, so I'm guessing tty1 for some reason tends to get started on rebuild switch :man_shrugging:
