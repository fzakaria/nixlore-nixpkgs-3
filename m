From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs forever
Date: Thu, 29 May 2014 11:25:21 +0000
Message-ID: <2780.c44522571@nixpkgs.nixlore.dev>
In-Reply-To: <2780@nixpkgs.nixlore.dev>
References: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780#issuecomment-44522571
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When systemd actually hangs, pay attention to what time it happened.
Then, either at that time, or just after you reboot, do the following:

In the console, login as root (or in a terminal, switch to the root user using `su`, for instance), and run `journalctl -n 2000`. This shows the latest 2000 lines in the journal.
Then page down to see if you find any error or failure (especially from systemd).

To find what you're looking for quickly, pay attention to the date/time on the left side, and compare to the time the hang happened. The latest 2000 lines in the journal can span from just a few minutes to several days, depending on how noisy your system is.

You may also try something like `journalctl -n 10000 | grep systemd` to search for systemd-related messages only.
