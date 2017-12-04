From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups: 2.2.2 -> 2.2.6
Date: Mon, 04 Dec 2017 20:58:28 +0000
Message-ID: <32207.c349103125@nixpkgs.nixlore.dev>
In-Reply-To: <32207@nixpkgs.nixlore.dev>
References: <32207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32207#issuecomment-349103125
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased this on the current staging, cleaned up the original patch, updated `nixos/tests/printing.nix` (now the test passes [1]), and added a patch that fixes the mess with the configure flags. In the process I have discovered that `$lib/lib/libcups.so.2` and `$lib/lib/libcupscgi.so.1` are meant to refer to `$out/share/cups`. Since previously they referred to the literal `$(out)/share/cups` and CUPS was working anyway, I have just nixed those refs. This patch also fixes the CUPS LPD systemd unit which was dysfunctional with its `ExecStart=-$(lib)/lib/cups/daemon/cups-lpd`, although it must have been unused. I have not tested printing on a physical printer yet.

[1] `lpstat -H` is documented to `Show the server hostname and port`, so the old CUPS was wrong to display the socket path. The new CUPS still listens on the socket.
