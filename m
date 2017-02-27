From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: don't try to figure out active targets ourselves
Date: Mon, 27 Feb 2017 04:38:06 +0000
Message-ID: <23224.c282626347@nixpkgs.nixlore.dev>
In-Reply-To: <23224@nixpkgs.nixlore.dev>
References: <23224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23224#issuecomment-282626347
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These VM tests seem to pass after this change:

1. ec2.nix (modified to test the failing case that inspired this change)
2. boot.nix
3. boot-stage1.nix
4. login.nix
5. misc.nix

Not sure which ones (if any) really stress the `systemd` target stuff though...

Is there a way (outside of Hydra) to run the full suite of VM tests and get a pretty report of which pass and which fail?
