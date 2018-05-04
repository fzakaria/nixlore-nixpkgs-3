From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out and clean up fsck and auto-resizing options
Date: Fri, 04 May 2018 03:44:06 +0000
Message-ID: <39934.c386498994@nixpkgs.nixlore.dev>
In-Reply-To: <39934@nixpkgs.nixlore.dev>
References: <39934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39934#issuecomment-386498994
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regardless, auto-fsck'ing is a bad idea, at least on fresh booted images (like in EC2), where the disk is pristine and doesn't need a check before a resize.

If the disk is clean the fsck should be a no-op. The real problem is the `-f` flag passed to fsck in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L308.
