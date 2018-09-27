From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Thu, 27 Sep 2018 02:27:34 +0000
Message-ID: <42569.c424935891@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-424935891
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see the `monitored file '/etc/resolv.conf' was written to` line in `journalctl -u nscd`, so it seems like it should be working.

I'll try with 521465596b178230ec46a3f0ab9026dac7cc58aa for a few days and see if the flakiness returns.

With that change, `journalctl -u nscd` says this:

```
Sep 26 22:26:08 alpha nscd[17574]: 17574 monitored file `/etc/resolv.conf` was written to
Sep 26 22:26:08 alpha nscd[17574]: 17574 monitoring file `/etc/resolv.conf` (5)
Sep 26 22:26:08 alpha nscd[17574]: 17574 monitoring directory `/etc` (2)
```
