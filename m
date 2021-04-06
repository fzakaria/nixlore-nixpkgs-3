From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random test failures in nixos.tests.boot.biosUsb
Date: Tue, 06 Apr 2021 23:02:19 +0000
Message-ID: <15690.c814488510@nixpkgs.nixlore.dev>
In-Reply-To: <15690@nixpkgs.nixlore.dev>
References: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690#issuecomment-814488510
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be failing inside SeaBIOS; my hypothesis is that we're hitting SeaBIOS' timeout on USB I/O (which is [~5s](https://review.coreboot.org/plugins/gitiles/seabios/+/refs/heads/master/src/hw/usb.h#90))

Given that this seems to succeed when it's retried, presumably because of lower overhead on whatever machine's getting used for the build: can we do something to force the USB image to remain resident in the disk cache throughout the test, e.g. by using vmtouch?
