From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs:Always import from /dev/disk/by-id
Date: Sat, 19 Dec 2015 17:54:51 +0000
Message-ID: <11668.c166010211@nixpkgs.nixlore.dev>
In-Reply-To: <11668@nixpkgs.nixlore.dev>
References: <11668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11668#issuecomment-166010211
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn I think backporting this could be a little too risky for 15.09. IIRC, I think there are (were?) block devices that do **not** appear in `/dev/disk/by-id`. If your root pool has one of those devices, then suddenly, after upgrading your "stable" NixOS channel, your system stops booting because `zpool import` can't find it (which is especially aggravating if your machine is hundreds or thousands of KMs away from you)...

Speaking of which, at some point in the future we should probably add an option to override this new behavior, just in case someone wants to use ZFS with one of these non-standard block devices. (Or maybe my knowledge is outdated and you can disregard this entire comment?).
