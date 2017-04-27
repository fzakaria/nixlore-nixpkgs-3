From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: switch to use the common make-disk-image.nix
Date: Thu, 27 Apr 2017 00:44:04 +0000
Message-ID: <25197.c297580020@nixpkgs.nixlore.dev>
In-Reply-To: <25197@nixpkgs.nixlore.dev>
References: <25197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297580020
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, you *really* shouldn't need to emulate anything... you should just use the latest `qemu` and use `-o force_size` with the `vpc` type. That will produce an Azure-compatible VHD.

And yes, I think the `stat` verification are valid... this is the key post: https://bugs.launchpad.net/qemu/+bug/1490611/comments/36

I'd say I'd try to test this this weekend, but my list of extra things to test for random projects is already too long.
