From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Sat, 03 Sep 2022 17:41:02 +0000
Message-ID: <54707.c1236170280@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1236170280
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was confused by [the docs for the option `tmpOnTmpfsSize`](https://search.nixos.org/options?channel=22.05&show=boot.tmpOnTmpfsSize&from=0&size=50&sort=relevance&type=packages&query=boot.tmpOnTmpfsSize). I think they are incomplete/incorrect. It is unclear what 100% means, and the option to specify size directly (as you did) is omitted. Do you agree? Should we submit a pull request for the change?

I don't agree, actually. The docs say,

> Percentage is defined by systemd.

which is correct. The value is put straight into `tmp.mount` and not interpreted by NixOS at all, so it would be inappropriate to duplicate systemd's documentation here as it may not stay up to date.

Systemd's [documentation](https://www.freedesktop.org/software/systemd/man/systemd.mount.html) for `Options` says,

> Mount options to use when mounting

so these values aren't interpreted by systemd either. They're given to `mount` and finally interpreted by the `tmpfs` driver. The [documentation](https://www.man7.org/linux/man-pages/man5/tmpfs.5.html) for that says,

> The tmpfs filesystem supports the following mount options:
>
>  *size=bytes*
>  Specify an upper limit on the size of the filesystem. [etc.]

I don't think the trail to that is particularly hard to follow, but perhaps it would save some inconvenience if the documentation was changed to say:

> Size of the tmpfs mounted on `/tmp`. Given to `systemd.mount(5)` as-is and ultimately passed to `tmpfs(5)`.
