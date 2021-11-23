From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia.nix provides wrong udev when nvidia is card1
Date: Tue, 23 Nov 2021 19:58:48 +0000
Message-ID: <87788.c977101810@nixpkgs.nixlore.dev>
In-Reply-To: <87788@nixpkgs.nixlore.dev>
References: <87788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87788#issuecomment-977101810
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might have just had this issue. I reset my bios settings and it took me a while to realize it had re-enabled the Intel iGPU, and the display manager was failing to show up. I didn't realize until I saw 2 nodes in /dev/dri. It was working some of the time, I think it could be due to random module loading order? I think https://github.com/NixOS/nixpkgs/issues/128591 could be a related issue too.
