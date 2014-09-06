From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Linux kernel: enable CONFIG_CHECKPOINT_RESTORE
Date: Sat, 06 Sep 2014 16:23:15 +0000
Message-ID: <3545.c54717565@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545#issuecomment-54717565
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no necessary options I think. Just CONFIG_EXPERT itself.
It's just that CONFIG_EXPERT makes a bunch of options configurable and
the nixpkgs default kernel-configuration chooser script (that answers M
in most cases, Y in most other, except for things that were explicitly
overriden) enables those, which is probably not what we want, except for
CONFIG_CHECKPOINT_RESTORE.

So what we need is a way to enable CONFIG_EXPERT, but not enable any
option that depends on it. As this changes from version to version, this
logic has to be derived automatically (someone will need to script that)
or we need to manually find this out for every new kernel version and
put these options in our config. I have no idea how often this changes,
but missing one will probably result in a very odd kernel (at runtime)
as CONFIG_EXPERT has the more exotic features in it.
