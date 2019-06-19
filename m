From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Wed, 19 Jun 2019 00:20:00 +0000
Message-ID: <61098.c503358479@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#issuecomment-503358479
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and tested locally using `systemd.package` again. I got hit by https://github.com/NixOS/nixpkgs/issues/31540, but that appears to be unrelated to this change. Otherwise everything seems OK!

@flokli I haven't contacted upstream yet, I'll try to get that done in the next couple of days.

I realised why the overrideDerivation in `boot/systemd.nix` didn't work - I was doing `-I ~/nixpkgs` instead of `-I nixpkgs=~/nixpkgs`. Oops! I'll look into it again. Would it make sense to add some foolproofing around that, i.e. warn if the added path is a nixpkgs tree?
