From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glusterfs: 3.12.12 -> 4.0.0
Date: Tue, 09 Apr 2019 17:57:25 +0000
Message-ID: <49743.c481364249@nixpkgs.nixlore.dev>
In-Reply-To: <49743@nixpkgs.nixlore.dev>
References: <49743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49743#issuecomment-481364249
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 Sure, which parts do you want to know about?

What I was saying in my post is: GlusterFS does not only include some C programs. The servers included will also invoke other utilities, sometimes across multiple machines, with `bash` and `python`. They only do that when you use certain features. There are/were paths hardcoded in those external-tool invocations that don't work on NixOS.

For the PR I made, I tried to test as many Gluster features as possible (e.g. geo-replication) to see if I hit any such hardcoded paths. With new Gluster releases, they may have added more features (and thus such paths), which ideally should also be tested.

Hope that helps; don't hesitate to ask more.
