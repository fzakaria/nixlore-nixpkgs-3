From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.8.2 -> 0.8.3
Date: Sat, 18 Jan 2020 18:57:33 +0000
Message-ID: <77652.c575928632@nixpkgs.nixlore.dev>
In-Reply-To: <77652@nixpkgs.nixlore.dev>
References: <77652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77652#issuecomment-575928632
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the changes to work with kernel `5.4.11-hardened`
zfsonlinux/zfs#9089 has a change that bends a systemd unit to `/dev/null/` but something else in the build tried to run `sed -i` against that, which fails.
It sounds like the change is Debian-specific, so I am partially reverting that particular diff.

Edit: Confirmed working with `4.19.95-hardened` as well. Now my poor m3 laptop CPU is done building kernels :D
