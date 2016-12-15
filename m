From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Thu, 15 Dec 2016 17:03:02 +0000
Message-ID: <21150.c267382226@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267382226
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens when attempting to start SSSD with nscd present:
```
sssd[26627]: NSCD socket was detected. NSCD caching capabilities may conflict with SSSD for users and groups. It is recommended not to run NSCD in parallel with SSSD, unless NSCD is configured not to cache the passwd, group, netgroup and services nsswitch maps.
sssd.service: Control process exited, code=exited status=4

```

Investigating.
