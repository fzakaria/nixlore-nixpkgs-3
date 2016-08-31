From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS switches to a terminal from X11 on switch
Date: Wed, 31 Aug 2016 21:13:32 +0000
Message-ID: <18158.c243903858@nixpkgs.nixlore.dev>
In-Reply-To: <18158@nixpkgs.nixlore.dev>
References: <18158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18158#issuecomment-243903858
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have kind of a related issue. When a `nixos-rebuild switch` upgrades systemd, pressing Alt and cursor keys left or right in X will switch to another tty and also propagate that key event to X.

This could possibly be related to https://github.com/systemd/systemd/issues/3842 as `systemctl daemon-reexec` is be called to upgrade systemd. The linked Debian bug report has more details on the tty issues that seem to match our symptoms: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=834367

I'll apply the patch and test if that fixes the problem.
