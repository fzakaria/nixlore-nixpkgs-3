From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Wed, 06 Jun 2018 09:28:12 +0000
Message-ID: <39225.c395005911@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-395005911
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Thanks for ruling this out!

Looking into the stack trace once more, it seems that current->fs is NULL, and I confirmed this by running [this patched version of SPL](https://github.com/clefru/spl/commit/d40c4bd007b401eb4ea0a146c1a89ec1d71f99bd). Almost nothing in the kernel checks for current->fs == NULL except for a single file, so I am not sure why this is the case. My assumption would have been to have a valid current->fs from the modprobe task loading the module.

I'll try to see how ZFS behaves without the vn_set_fs_pwd call, which seems a bit pointless if current->fs isn't valid in the first place.
