From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Mon, 06 Jan 2020 05:41:57 +0000
Message-ID: <63821.c571011895@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#issuecomment-571011895
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is failing the OfBorg build check on x86-64 too.

And `nix-review pr 63821` on my system

```
builder for '/nix/store/qhrfzhwkgqzq969v7c7kbdidln8qmg9l-ntpsec-1.1.7.drv' failed with exit code 1; last 10 log lines:
  
  ../../ntpd/ntpd.c: In function 'parse_cmdline_opts':
  ../../ntpd/ntpd.c:334:4: warning: implicit declaration of function 'strlcpy'; did you mean 'strncpy'? [-Wimplicit-function-declaration]
    334 |    strlcpy(statsdir, ntp_optarg, sizeof(statsdir));
        |    ^~~~~~~
        |    strncpy
  
  Waf: Leaving directory `/build/ntpsec-1.1.7/build/main'
```
