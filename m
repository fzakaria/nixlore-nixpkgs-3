From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Wed, 22 Aug 2018 11:28:28 +0000
Message-ID: <16090.c415000624@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-415000624
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is not fixed, and the race is still present in the master branch. I have submitted a PR though, and I would welcome testing.

The root cause of this is that if hostapd.service loses the race against br0-netdev.service the latter will call `ip link wlp4s0 set master br0` which fails if hostapd hasn't put the device into AP mode yet. The failure bubbles up and the bridge setup all together fails.

The fix is moving hostapd between br0-netdev.service by hanging it below network-link-wlp4s0.service which br0-netdev.service depends on. This is mostly achieved by cleaning up the "after" clause and introducing a requiredBy clause. See PR for a PDF of the cleaned-up systemd dependency tree.
