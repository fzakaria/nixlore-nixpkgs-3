From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Tue, 29 Dec 2026 08:31:24 +0000
Message-ID: <608412.c8179542206@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8179542206
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just hit this (ie. no wifi card on boot) and found the workaround on arch forums before finding this thread. 

As noted in https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8158304067, a simple reboot wont work, you need to cut off power for a while before rebooting (not sure why: capacitors holding on value ?).

I dont know how this type of bug is usually handled (i.e., the new firmware may bring fixes to other platforms while giving headaches to many thinkpad/atheros users) but maybe it's worth reverting https://github.com/NixOS/nixpkgs/commit/4689f9c4bd6b00b086f27b90c6d172dc90b54d86, at least on stable  (or provide it as linux-firmware-latest so users can use it)
