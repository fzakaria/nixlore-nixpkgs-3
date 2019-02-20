From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 20 Feb 2019 13:39:21 +0000
Message-ID: <45670.c465577190@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465577190
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes of course you are both right. I should have been mentioning, which parts of the branch i see as relevant for this PR.

The order of systemd service execution i see as highly relevant, because currently log files are clobbered with failures because of dependent services did not start and e.g. execution of tests is taking long because of the restarts (That accounts for a simple deploy or reboot as well). Adding order is a cheap win, imho.

The change from cfssl to multirootca i see as relevant as well, i just can't explain it well because of missing knowledge and lack of terminology. Naively speaking, it fills the gap to deliver the security purpose of mutual TLS secured communication when relying on easyCerts.

The other changes are indeed not related to this PR and stem from me getting into running helm chart deployments on the nixos kubernetes module cluster.
