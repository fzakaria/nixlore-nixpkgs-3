From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sat, 02 Feb 2019 12:53:33 +0000
Message-ID: <50234.c459962945@nixpkgs.nixlore.dev>
In-Reply-To: <50234@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#issuecomment-459962945
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried any other special characters (http://www.asciitable.com/)?
> 
> Assuming the format is the same as `fstab`, at least `tab` would need special attention (http://man7.org/linux/man-pages/man5/fstab.5.html). The `/proc` manpage doesn't give additional info (http://man7.org/linux/man-pages/man5/proc.5.html).

Given the manual specifically mentions tabs I guess it does make sense to escape that character as well. I have not tried any other characters, and without a use case or documentation specifically stating what characters are accepted and how to handle them I don't think that we really should support other characters.

> And is there any reason why you think this might work differently on ZFS vs BTRFS (or ext etc.)?

No reason. More testing is better and I'm not familiar enough with this script to be 100% certain of my change without peer review or other people testing it.
