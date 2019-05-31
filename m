From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/make-ext4: bump fudge factor to 96 MiB
Date: Fri, 31 May 2019 00:32:58 +0000
Message-ID: <62262.c497533124@nixpkgs.nixlore.dev>
In-Reply-To: <62262@nixpkgs.nixlore.dev>
References: <62262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62262#issuecomment-497533124
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an annoying issue...

The [hydra max output size](https://github.com/NixOS/hydra/blob/1be7de15a8be73cfcfeb0e326453d49f61083ba2/src/hydra-queue-runner/hydra-queue-runner.cc#L50) is `2LL << 30` or exactly two gibibytes.

The output size of `sd_image` has [been slowly flirting with the limit](https://hydra.nixos.org/job/nixos/release-19.03/nixos.sd_image.aarch64-linux#tabs-charts), that change initially was implemented to buy some more time.

With this change, the output is now 14.13MiB over the limit.
```
nix path-info -s ./result*
with-changes      2162304232
before-changes      2078430440
```
I say it is annoying because even without having seen and explored the repro, I have no doubts that it could happen. I don't remember what, but I seem to recall having seen something similar with an ext tool when cutting down the slack in the image.

Tangential to your issue (I think) improvements could be made so that `sd_image` uses the ext4 partition for boot, reducing some duplication, and allowing to reduce the FAT32 partition size to the minimum required for the Raspberry Pi. That would allow the gained space to be redistributed to the ext4 partition.

(And obviously, the better solution would be to explore and trim the installer image, if still possible.)
