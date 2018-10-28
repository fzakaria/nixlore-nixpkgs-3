From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Sun, 28 Oct 2018 20:43:35 +0000
Message-ID: <42569.c433739720@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-433739720
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long radio silence here.

I tried with https://github.com/NixOS/nixpkgs/commit/c8805477e8b5629505e41fef24693643fbadefb3 for a week or two.  I didn't see any lookup failures in the nightly vpn + git fetch job.  However, I did see occasional failures in another job that runs every 15 mins.

However, after reverting back to the original state (with `libc_restart='${pkgs.systemd}/bin/systemctl try-restart --no-block nscd.service`), I _also_ saw a few failures in that every-15-mins job.  So it's kind of inconclusive, alas.  :-/
