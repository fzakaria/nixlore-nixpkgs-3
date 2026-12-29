From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: handle empty /etc/machine-id
Date: Tue, 29 Dec 2026 13:37:42 +0000
Message-ID: <605193.c8187337177@nixpkgs.nixlore.dev>
In-Reply-To: <605193@nixpkgs.nixlore.dev>
References: <605193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605193#issuecomment-8187337177
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you, fix looks good but I think it doesn't fix the underlying issue completely. `nixos-install` with an immutable /etc still fails: without a machine ID, bootctl install tries to write /etc/kernel/entry-token and hits the read-only /etc.

I pushed a fix to handle that part too.
