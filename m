From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Sun, 04 Sep 2016 13:15:06 +0000
Message-ID: <17822.c244602959@nixpkgs.nixlore.dev>
In-Reply-To: <17822@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#issuecomment-244602959
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's this part:

```
finalising the installation...
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sda...
Installing for i386-pc platform.
Installation finished. No error reported.
setting up /etc...
mount: mount point /dev/pts does not exist
```

Presumably that's the remount part in the activation script. Probably this `runInLinuxVM` stuff should mount `/dev/pts` as well.
