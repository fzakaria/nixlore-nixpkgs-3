From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init NixOS module: fix (I think) race condition with network
Date: Thu, 16 Feb 2017 15:13:45 +0000
Message-ID: <22869.c280357720@nixpkgs.nixlore.dev>
In-Reply-To: <22869@nixpkgs.nixlore.dev>
References: <22869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22869#issuecomment-280357720
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I added a `before = [ "sshd.service" ];` which I think fixes the race with the disk resize check. Should be mergeable now. At some point I'll fix up the test to more explicitly test slow network setup by introducing artificial delay in networking (by forcing some sort of sleep as a dependency of network-pre or something like that), but this should be strictly better than before now.
