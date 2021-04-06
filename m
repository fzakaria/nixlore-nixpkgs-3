From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 06 Apr 2021 21:09:07 +0000
Message-ID: <85039.c814441713@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-814441713
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally booted ArchLinux again and found, that the kernel module `i7core_edac` was loaded (even though I have an Intel Xeon E5606, not an i7). I then booted up NixOS again and `modprobe i7core_edac` makes `ras-mc-ctl --error-count` show my RAM sticks correctly. If I unload the module again, `ras-mc-ctl --error-count` prints `ras-mc-ctl: Error: No DIMMs found in /sys or new sysfs EDAC interface not found.` again.
Any idea why the module isn't loaded automatically on NixOS but seems to be loaded automatically on ArchLinux?
