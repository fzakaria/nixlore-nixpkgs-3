From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xbacklight reports "No outputs have backlight property"
Date: Sat, 20 Apr 2019 16:35:52 +0000
Message-ID: <59927.c485141310@nixpkgs.nixlore.dev>
In-Reply-To: <59927@nixpkgs.nixlore.dev>
References: <59927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59927#issuecomment-485141310
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it. The solution is to use `acpilight` which has a binary with the same name called xbacklight so the old `xorg.xbacklight` has to be removed. On top of that   `hardware.brightnessctl.enable = true;` has to be enabled and your user has to be added to the "video" group. After that `xbacklight -list` should return all controllable displays
