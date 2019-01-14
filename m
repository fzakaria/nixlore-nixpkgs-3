From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Mon, 14 Jan 2019 12:23:43 +0000
Message-ID: <53935.c453987440@nixpkgs.nixlore.dev>
In-Reply-To: <53935@nixpkgs.nixlore.dev>
References: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935#issuecomment-453987440
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A linux system can become unresponsive for quite some time until the OOM killer resolves the problem.

Actually I noticed that the usual Linux config behaves extremely badly for me &ndash; with `/tmp` as %50 RAM tmpfs, moderately filled, no swap and overall RAM filled by nix builder jobs, I get complete lag for dozens of minutes, i.e. not a single X screen redraw or any kind of response (my patience usually runs out much earlier, I've never seen it recover).  EDIT: the builders have lowered CPU and I/O priorities, of course.
