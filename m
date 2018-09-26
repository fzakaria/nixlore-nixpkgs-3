From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Wed, 26 Sep 2018 07:27:41 +0000
Message-ID: <42569.c424613903@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-424613903
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 Thank you for the data. One other thing you should also see. The journal of `nscd.service` should show you that nscd recognized that `/etc/resolv.conf` was written to:
```
<date> <host> nscd[<pid>]: <pid> monitored file `/etc/resolv.conf` was written to
```
If this does not happen, this would explain why nscd does not resolve hosts correctly after switching to vpn. This would look like:
- A bug in nscd's file change detection logic and/or
- A filesystem bug hiding changes from nscd

As a mitigation, could you please do one more thing. Instead of restarting nscd, could you run `nscd --invalidate hosts` and see if that fixes your problem? If so, we could merge that back into `resolvconf.conf` instead of reverting the change altogether.
