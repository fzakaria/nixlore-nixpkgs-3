From: "MHOOO" <MHOOO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Sat, 09 Jan 2021 08:21:50 +0000
Message-ID: <6265.c757115422@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-757115422
X-GitHub-Login: MHOOO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue here after a failed upgrade to 20.9.
I tried 2 sandisk 64gb usb sticks with dd, rufus (various settings), but the boot never worked. For some reason mounting the partition with the iso connects always timeouted.
Then I tried a 1gb usb stick that I've had for over 10 years... possibly only supporting usb 2 and it immediately worked.  After 6 hours of trying with the other two...
Maybe upping the timeout might help, or re-scanning for usb devices? I've noticed in particular, that when inside the interactive console, fdisk -l never finds the "newer" usb sticks. I have to physically reconnect it, before fdisk finds those two sandisk sticks.
Maybe this info will help someone else in the future.
