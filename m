From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journalctl refuses to read user logs
Date: Thu, 29 Sep 2016 20:14:16 +0000
Message-ID: <16954.c250578128@nixpkgs.nixlore.dev>
In-Reply-To: <16954@nixpkgs.nixlore.dev>
References: <16954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16954#issuecomment-250578128
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was the problem. I needed to `zfs set acltype=posixacl` on the pool, then restart systemd-journald.

I'd like to say it should be set by default, but so far I don't think there's any way to declaratively set ZFS attributes.
