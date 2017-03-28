From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce: add screenLock option
Date: Tue, 28 Mar 2017 18:39:25 +0000
Message-ID: <23492.c289864949@nixpkgs.nixlore.dev>
In-Reply-To: <23492@nixpkgs.nixlore.dev>
References: <23492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23492#issuecomment-289864949
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have caused a fun new bug in my system.

Basically, if you have xlockmore installed in the user environment -- as you would, to make xfce screen-lock work -- then, with this change, the screensaver becomes unable to unlock itself. I have no idea how this could possibly be, but it's fixed by `nix-env -e xlockmore`.

My first suspicion was pam, as the pam input is optional in the xlockmore recipe, but both of the xlockmore binaries on my system link against pam.
