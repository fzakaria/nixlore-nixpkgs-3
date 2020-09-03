From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Thu, 03 Sep 2020 04:00:25 +0000
Message-ID: <82455.c686237212@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-686237212
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, I can confirm like benley that the issue is not just a "boots but breaks HDMI" in my case: after some upgrade, it appears that I also can't boot anymore (since I don't reboot often, it quite surprising to lose complete ssh access). It hangs at "Starting kernel" while it starts the kernel 5.7.18, even if I configure in `/config.txt`:

    enable_uart=1
    force_turbo=1
 
and if I add in the console parameters `console=ttyS1,115200n8`. I installed this system quite a while ago, in 2018, and I was not having any issue so far. However, the kernel 5.6 is still booting fine. Will try to reinstall the new image to see if it helps.
