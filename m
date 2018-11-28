From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [aarch64] The sd-image-aarch64 FAT32 partition does not pass `fsck`
Date: Wed, 28 Nov 2018 03:05:13 +0000
Message-ID: <51150.c442302174@nixpkgs.nixlore.dev>
In-Reply-To: <51150@nixpkgs.nixlore.dev>
References: <51150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51150#issuecomment-442302174
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rest assured, you apparently did nothing out of the ordinary, looks like there were multiple issues. The at-the-time 4.0.19 release of `mtools` had issues. And there would still have been issues, now fixed.

The fix intends to keep this in check, by always `fsck`ing the FS to check for faults.
