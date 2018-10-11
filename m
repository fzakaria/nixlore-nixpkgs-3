From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix a container networking bug
Date: Thu, 11 Oct 2018 12:55:03 +0000
Message-ID: <47252.c428944141@nixpkgs.nixlore.dev>
In-Reply-To: <47252@nixpkgs.nixlore.dev>
References: <47252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47252#issuecomment-428944141
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll merge this now as there were no objections. It's probably not the best possible solution but works for now. We should try to refactor and simplify the networking dependencies eventually.

An alternative would be to just let `systemd-networkd` handle container networking (it's designed to work well with `systemd-nspawn` containers out of the box) and drop the scripted setup for containers.
