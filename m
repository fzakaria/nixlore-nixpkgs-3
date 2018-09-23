From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Sun, 23 Sep 2018 14:17:21 +0000
Message-ID: <42569.c423819848@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-423819848
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to revert this locally.

I began noticing after a `nixos-unstable` update in July that my DNS was ... flaky.  The main symptom was that, usually but not always, after connecting to my `vpnc` VPN, DNS lookups would still resolve to the public IPs rather than the private IPs.  But lookups would fail intermittently in other ways as well.

I finally had time to `strace` one such failure, and in so doing learned of the existence of `nscd`.  That gave me another thing to `git log --grep` for, which is how I found this commit.  `sudo systemctl restart nscd` immediately fixed the DNS misbehaviour I was diagnosing.  And reverting this commit seems to have cleared up all of the flakiness for me since I did it five days ago.
