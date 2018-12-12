From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 12 Dec 2018 14:30:45 +0000
Message-ID: <50316.rc241035226@nixpkgs.nixlore.dev>
In-Reply-To: <50316.rc241031928@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev> <50316.rc241031928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#discussion_r241035226
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.conf b/nixos/modules/services/system/nscd.conf
> @@ -4,25 +4,41 @@ paranoia                no
>  debug-level             0
>  
>  enable-cache            passwd          yes

Oh I misread: See the original commit message why we can't do this:

```
Note that we can not just put in /etc/nscd.conf:
enable-cache passwd no

As this will actually cause glibc to _not_ forward the call to nscd
at all, and thus never reach the nss modules. Instead we set
the negative and positive cache ttls  to 0 seconds as a workaround.
This way, Glibc will always forward requests to nscd, but results
will never be cached.
```
