From: "bertdemiranda" <bertdemiranda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access shared folder in virtualbox appliance
Date: Sun, 14 Oct 2018 15:33:24 +0000
Message-ID: <15760.c429636038@nixpkgs.nixlore.dev>
In-Reply-To: <15760@nixpkgs.nixlore.dev>
References: <15760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15760#issuecomment-429636038
X-GitHub-Login: bertdemiranda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also a problem on version 18.03 (exported from nixos-18.03.133236.8edf566ee40-x86_64-linux.ova).
I noticed that the access bits of the /media folder do not give r and x access for others (on e.g. /mnt and /nix they do).
On another guest system I have (a Debian Stretch system) this access is enabled.
Doing a sudo chmod o+rx /media solved this problem.
