From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Tue, 09 Jul 2019 22:46:39 +0000
Message-ID: <22014.c509837956@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-509837956
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not completely, the FAT32 partition must exist to contain the firmware files for the Raspberry Pi, and u-boot in our use case. Though, the kernels and generations that u-boot will look at can be on the ext4 partition and [is the new default on the sd image since recently on unstable](https://github.com/NixOS/nixpkgs/pull/62462), and will be part of 19.09.
