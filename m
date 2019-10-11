From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/boot: Make sure interfaces are renamed in stage-1
Date: Fri, 11 Oct 2019 00:33:22 +0000
Message-ID: <68953.c540851979@nixpkgs.nixlore.dev>
In-Reply-To: <68953@nixpkgs.nixlore.dev>
References: <68953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68953#issuecomment-540851979
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp With this PR, even after fixing the typo mentioned by @emilazy I was experiencing the problems you mentioned in the NixOS Discourse thread, namely:
1. in stage-1 the network is still not renamed
2. in stage-2 the renaming fails because the interface is busy

However, after I applied the changes in the following commit on top of your PR, everything seems to be finally fixed for me on NixOS 19.09:
https://github.com/wizeman/nixpkgs/commit/5d9d8fadffad90439e52744fb530170979d5e4ec

I don't even want to pretend to understand how udev works -- the idea about adding `75-net-descriptions.rules` was taken from PR #47664. 

Note that I have only done limited testing on 2 machines: one using a static network config with networking enabled in the initrd and another one using NetworkManager (with networking disabled in the initrd). AFAIK I'm not using `systemd-networkd`.
