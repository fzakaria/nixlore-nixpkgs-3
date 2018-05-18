From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/home-assistant: ignore "Timer got out of sync" error
Date: Fri, 18 May 2018 21:12:03 +0000
Message-ID: <40735.c390333659@nixpkgs.nixlore.dev>
In-Reply-To: <40735@nixpkgs.nixlore.dev>
References: <40735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40735#issuecomment-390333659
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A combination of  `stress -c 4` (for my 4 cores) to get 100% CPU load and
`cpulimit -e /path/to/qemu-system-x86_64 -l 20 -f` to limit qemu to 20% CPU. Each alone wasn't enough but together they produced the error.
