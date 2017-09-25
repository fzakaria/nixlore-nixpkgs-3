From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Mon, 25 Sep 2017 07:04:06 +0000
Message-ID: <29290.c331794133@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331794133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eww, kernel errors related to the nouveau driver.  You can try to either (1) use the unfree driver as it tends to work better overall `services.xserver.videoDriver = "nvidia";` or (2) use a different kernel version, hopefully free from that bug.  16.09 used 4.4.x kernel and those will still be supported upstream for about half a year, or you may try a newer one, but there's no longterm-support version newer than the default 4.9.x yet, so you'd have to be switching over time (to 4.13 ATM).
