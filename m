From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] swapDevices.*.randomEncryption possible entropy starvation during boot
Date: Wed, 16 Oct 2019 06:47:18 +0000
Message-ID: <71204.c542548362@nixpkgs.nixlore.dev>
In-Reply-To: <71204@nixpkgs.nixlore.dev>
References: <71204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71204#issuecomment-542548362
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue. it might be related to changes in the kernel ? I had a similar problem in VMs, managed to work around it with via `security.rngd.enable` (+virtio but you should only need this setting)
