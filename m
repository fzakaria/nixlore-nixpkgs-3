From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sslh: don't run as nogroup
Date: Fri, 28 Feb 2020 16:07:35 +0000
Message-ID: <81297.c592580746@nixpkgs.nixlore.dev>
In-Reply-To: <81297@nixpkgs.nixlore.dev>
References: <81297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81297#issuecomment-592580746
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expected that DynamicUser would mess with iptables's `--uid-owner` (used in transparent mode) but it seems that it still works.
I put this PR on top of https://github.com/NixOS/nixpkgs/pull/77982 and the test still passes.
