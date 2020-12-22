From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.extraTTYs has no effect
Date: Tue, 22 Dec 2020 21:18:21 +0000
Message-ID: <88085.c749780602@nixpkgs.nixlore.dev>
In-Reply-To: <88085@nixpkgs.nixlore.dev>
References: <88085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88085#issuecomment-749780602
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I really know is that it used to work around last year. Sorry for the loose timeframe but this server's BMC is not usually accessed unless there's an emergency.  I looked more into it and I actually have a service unit for getty enabled on that serial port, except it doesn't  start for some reason on reboots (and nothing on the logs either). I could probably fix that by adding conditions (ttyS0 exists?/spawns later in the boot process) to the service but it used to work and I think it was related to extraTTYs.

But if that was completely useless, well, then I don't really know anything. I'll report if I find out exactly what happened, and may random people searching for the problem find this if it's more widespread.
