From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] swapDevices.*.randomEncryption possible entropy starvation during boot
Date: Thu, 17 Oct 2019 21:12:52 +0000
Message-ID: <71204.c543364064@nixpkgs.nixlore.dev>
In-Reply-To: <71204@nixpkgs.nixlore.dev>
References: <71204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71204#issuecomment-543364064
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.rngd cannot solve this, as it starts after swap configuration and thus after the long delay.
It may be possible to move it to an earlier point in the boot process, as it just requires hardware devices that should be available before swap.
