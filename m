From: "OOPMan" <OOPMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live USB/DVD fails in UEFI mode
Date: Thu, 09 Apr 2015 19:30:10 +0000
Message-ID: <7132.c91334550@nixpkgs.nixlore.dev>
In-Reply-To: <7132@nixpkgs.nixlore.dev>
References: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132#issuecomment-91334550
X-GitHub-Login: OOPMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tested using that mobprobe.blacklist setting and the system seemed to get to the point that X would be started (Systemd output was cleared away and only cursor left at top of screen) and the machine then hard-locked and had to be switched off. I tried this again with the systemd.unit=rescue.target and the machine once again hard-locked.

As an experiment, I entered my BIOS and enable the on-board Intel IGP and set it to be activated first and tried booting into NixOS again (Without the blacklist options though). Once again the machine hard-locked completely at the point where X would start.

:-/
