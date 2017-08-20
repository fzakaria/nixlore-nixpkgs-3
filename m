From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: long boot time on NixOS 15.09
Date: Sun, 20 Aug 2017 22:41:26 +0000
Message-ID: <11650.c323616717@nixpkgs.nixlore.dev>
In-Reply-To: <11650@nixpkgs.nixlore.dev>
References: <11650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11650#issuecomment-323616717
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a "fun" evening playing around with `grub-fstest`.

It turns out that pathname lookups in GRUB are simply `O(n)` lookups in the directory, without any use of e.g. the B-trees in XFS or the hash trees in ext4. But what's worse, on XFS the abstracted "list directory" operation also unconditionally reads the inode referred by the directory entry from disk to determine whether it's a directory or a regular file. (Unlike ext4, where that info is additionally stored in the directory entry itself).

Doing that twice (loading both kernel & initrd) on a `/nix/store` with 170 000 files took 17 minutes on spinning rust.

After setting `boot.loader.grub.copyKernels = true;` the booting is instant.

/me weeps
