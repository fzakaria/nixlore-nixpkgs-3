From: "greglearns" <greglearns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Tue, 16 Sep 2025 12:21:30 +0000
Message-ID: <23926.c3298421104@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-3298421104
X-GitHub-Login: greglearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting this solved my problem, followed by a rebuild, which then emptied out the old files in /boot/EFI/nixos with no other effort on my part:
```
boot.loader.systemd-boot.configurationLimit = 3;
```
Once that was set, it knew to automatically remove all of the old files, and it fixed itself. So, not only did it solve the problem of needing to remove old files in order to not fill the /boot partion in the future, it also solved the current problem of /boot being full due to /boot/EFI/nixos having too many old files.

Hope this helps someone.
