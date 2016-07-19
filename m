From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] Travis testing
Date: Tue, 19 Jul 2016 15:21:40 +0000
Message-ID: <17075.c233667607@nixpkgs.nixlore.dev>
In-Reply-To: <17075@nixpkgs.nixlore.dev>
References: <17075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17075#issuecomment-233667607
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of our problems with "no space left on device" are coming from /run/user/ which is a tmpfs and not from the ext4 partition. So removing all of the apt-get stuff is freeing up hard disk space but not memory. Perhaps we could just build everything straight on the ext4 partition instead, but I suspect that would slow everything down quite a bit.

For example: https://travis-ci.org/NixOS/nixpkgs/jobs/145846933
