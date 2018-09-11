From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Tue, 11 Sep 2018 22:06:36 +0000
Message-ID: <46541.c420442141@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-420442141
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All other binaries are just symlinks to pdata_tools like thin_check is, so they add nothing to the size of initrd,

Right, I didn't realize that, so adding them all is fine.

I like the idea to have one option to activate both the kernel module and necessary tools. My personal preference would be to have simple boolean options, sth like: `boot.initrd.lvmThin.enable` and `boot.initrd.lvmCache.enable` rather than a feature list (but that's not a strong opinion).

Let's wait a little and see what other people think about the 1MB increase in initrd size first.
