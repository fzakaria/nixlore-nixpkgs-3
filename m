From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Mon, 29 Jun 2020 17:03:47 +0000
Message-ID: <67902.c651245729@nixpkgs.nixlore.dev>
In-Reply-To: <67902@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#issuecomment-651245729
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it currently preserves the old behavior by default. You need to set `boot.loader.raspberryPi.firmwareDir = "/boot/firmware"` for this to work on newer images. I don't think the default should be changed so that devices that still use the old setup don't suddenly break.

I fixed the conflicts, but I haven't tested the new version at all, so this PR should not be merged yet.
