From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix a container networking bug
Date: Sun, 11 Nov 2018 12:33:54 +0000
Message-ID: <47252.c437666507@nixpkgs.nixlore.dev>
In-Reply-To: <47252@nixpkgs.nixlore.dev>
References: <47252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47252#issuecomment-437666507
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji  This commit actually causes bridges not to appear after `nixos-rebuild switch` if they have no preconfigured interfaces that they bridge (which is the case when doing container networking).  I think it should be reverted and we need to think of another way to fix this. #50208
