From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Sat, 25 Oct 2014 16:11:47 +0000
Message-ID: <4593.c60487691@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-60487691
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this PR isnt about mounting tmp on tmpfs. That functionality is already
merged.

This is about having tmpsize setting which is to match the other settings
including boot.runSize, boot.devShmSize and boot.devSize all of which
specify tmpfs sizes as percentages of RAM. It is having a consistent API
that matters not how its currently implemented.

Also tmpfs uses swap once its percentage of RAM is exhausted so its not
really any different from normal builds.
