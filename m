From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Thu, 20 Jun 2019 09:05:51 +0000
Message-ID: <31540.c503944573@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-503944573
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add another data point: I switched my `nixos-unstable` system to the current version at 83ba5afcc96 today. Afterwards, `systemd-timesync.service` would no longer start, failing with an error. I found this ticket and erased `/var/lib/systemd/timesync` and `/var/lib/private/systemd/timesync`, which did fix the issue.
