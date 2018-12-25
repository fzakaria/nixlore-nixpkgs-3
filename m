From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes eval issues in hydra by setting AArch64 as limited support
Date: Tue, 25 Dec 2018 09:53:51 +0000
Message-ID: <52721.c449833856@nixpkgs.nixlore.dev>
In-Reply-To: <52721@nixpkgs.nixlore.dev>
References: <52721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52721#issuecomment-449833856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `sd_image` for aarch64 is using `linuxPackages_latest`, and that's still blocking now due to zfs being used by default and not updated to support the newest kernel yet.  @dezgeg (author of that): perhaps it would be easier to maintain if switched to 4.19?  _BTW, I assume it's about time to consider switching the default kernel to 4.19 anyway._
