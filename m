From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp: No batteries detected.
Date: Mon, 09 Nov 2015 14:01:19 +0000
Message-ID: <10923.c155069680@nixpkgs.nixlore.dev>
In-Reply-To: <10923@nixpkgs.nixlore.dev>
References: <10923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10923#issuecomment-155069680
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I _think_ this is a hardware/kernel issue but I'm not sure. Let's investigate:
1. `ls /sys/class/power_supply`, notice anything battery-ish (suppose it's `BAT0`).
2. `cat /sys/class/power_supply/BAT0/energy_now` (to make sure it works).
3. Trigger the bug.
4. Try (2) again.

If this works then I suppose it's a bug in TLP _and_ Gnome3. If not, it's likely an ACPI issue.
