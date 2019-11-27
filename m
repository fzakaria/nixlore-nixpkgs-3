From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 11:13:47 +0000
Message-ID: <73989.c559043875@nixpkgs.nixlore.dev>
In-Reply-To: <73989@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#issuecomment-559043875
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the build failure - I copied the test structure from the kerberos tests, which I wrote last year. It turns out they were never enabled in `release-combined.nix`, because I didn't know this was a necessary step, and the way I'd been calling them doesn't work.
