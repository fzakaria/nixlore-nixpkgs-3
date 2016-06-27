From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Mon, 27 Jun 2016 15:34:27 +0000
Message-ID: <16460.c228782694@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228782694
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda, I left my machine overnight (after mashing the keyboard for 30 seconds) and it was still hung, so I don't think it's a matter of waiting. Also, I would expect cryptsetup to read at most a few KiB, though I couldn't find documentation of exactly how much it reads.

Has anyone gotten systemd-cryptsetup working with NixOS? Even if that works, there's a regression here I'd like to track down.

I think my next step, when I have some time, will be to put `dd if=/dev/urandom of=/dev/null count=...` into postBootCommands to test the theory that reading `/dev/urandom` hangs.
