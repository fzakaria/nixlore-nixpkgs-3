From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Sun, 26 Sep 2021 22:06:45 +0000
Message-ID: <42127.c927380101@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-927380101
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're also uniquely in a good position to make initrd signing happen without the suggested modular approach. This is all a fair bit of work though (inspiring as it is), and requires booting with systemd which we also still don't do after several years of drafts from various people (latest, most likely one being #120015).

We should probably keep discussion on the issue at hand, which is just implementing signed boot at all. Some separate issues to support each of the features drafted in that blog post with an overall tracking issue likely makes more sense.

This issue *is* the first step of that big plan, it'd just be a shame if we still couldn't use secure boot at all in 3 years because we're too busy implementing some cutting edge initrd module system :)
