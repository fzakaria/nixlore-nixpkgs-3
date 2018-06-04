From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Mon, 04 Jun 2018 16:19:35 +0000
Message-ID: <39225.c394414097@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-394414097
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on accessing fs->lock in the vn_set_fs_pwd function. fs is an fs_struct that is labelled "__randomize_layout". [LWN](https://lwn.net/Articles/722293/) says:

> There is one major caveat to structure randomization: to build third party or out-of-tree kernel modules against a kernel with randomized structures, the randomization seed is required.

As fs_struct is pretty much the first struct that zfs accesses (we are failing right after _init) my hunch is that we are broken by randstruct. I haven't found a way to disable this yet.
