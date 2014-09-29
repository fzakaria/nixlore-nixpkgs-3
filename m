From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Dont Merge] nixos-iso: Add zfs / btrfs to supportedFilesystems
Date: Mon, 29 Sep 2014 02:45:04 +0000
Message-ID: <4213.c57111489@nixpkgs.nixlore.dev>
In-Reply-To: <4213@nixpkgs.nixlore.dev>
References: <4213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4213#issuecomment-57111489
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington In short, I think it would be fine (and a good idea) to add built-in ZFS support to the ISO.

Here's the long version of what I think about this:

If I'm not mistaken, it took around 9.5 months to go from zfs-0.6.2 to zfs-0.6.3, and in the mean time it fell behind quite a bit: AFAICS 0.6.2 supported only kernel 3.11, while by the time 0.6.3 was finally released the newest kernel was already 3.15 (but I don't know which kernel NixOS was using as the stable one during this whole time).

First of all, it's possible that such a long release time could have been an outlier.

But more importantly, this was not such a big problem for the following reasons:

Usually, the problem with newer kernels is that sometimes kernel APIs change, and ZFS fails to build against the newer APIs. But usually the fix is trivial (or almost trivial), because most API changes are insignificant or relatively simple to adapt to. In fact, usually most new kernels were supported in the zfs git repositories within a relatively short time period (usually within a week or so, sometimes even before the kernels were even released).

So what I did during this time was to keep backporting these patches to the stable (0.6.2) spl/zfs derivations, so that they kept building with newer kernels in NixOS.

Another option is that if it's not easy to backport these patches, we can switch to the splGit/zfsGit derivations, which can be built off any specific git commit that we want. This might sound dangerous but in practice it has worked quite well: I ran my systems on specific git commits for months, and it was quite stable during the whole time (in fact, it was even more stable than the stable release).

I think there was only one serious bug committed to the git repositories in-between the 0.6.2 and 0.6.3 releases, and IIRC it was discovered and fixed within a few days, so even if we were using splGit/zfsGit, the chances that we would have used broken code would have been quite small.

Anyway, if this ever becomes a substantial problem, it would be quite easy to revert support for ZFS in the ISO, so I think this is not a problem at all...
