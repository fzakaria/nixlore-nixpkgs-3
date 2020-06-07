From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi3 Aarch64: Inconsistent uboot binary names
Date: Sun, 07 Jun 2020 23:24:53 +0000
Message-ID: <55112.c640295456@nixpkgs.nixlore.dev>
In-Reply-To: <55112@nixpkgs.nixlore.dev>
References: <55112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55112#issuecomment-640295456
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely still an issue, and the solution would likely be to make sure the sd image is generated using the same tooling as those options, and vice-versa, making sure those options are built with the expectation of being used with the sd image.

One issue, though, is that the sd image is **not** a raspberry pi image. A solution to this issue must keep that in mind. The "FIRMWARE" partition is literally that, a binary blob that happens to be a FAT32 partition, which allows the raspberry pi to run u-boot.
