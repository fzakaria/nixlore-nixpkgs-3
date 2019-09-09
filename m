From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: segfault in simpleTpmPk11 during ssh
Date: Mon, 09 Sep 2019 02:20:12 +0000
Message-ID: <68320.c529276120@nixpkgs.nixlore.dev>
In-Reply-To: <68320@nixpkgs.nixlore.dev>
References: <68320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68320#issuecomment-529276120
X-GitHub-Login: reanimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see NixOS is on Trousers 0.3.13.

I looked at the changelog for 0.3.14 (the last release)
```
* TROUSERS_0_3_14
- Changes to support OpenSSL 1.1.0
- Removed some warnings for proper builds
- Changes to allow building on OS X
- Fixed memory leaks
- Fixed failure to recognize connections from localhost over IPv6
- Fixed for an exploitable local denial of service in tcsd
```

I imagine this is the result of using the older release with a newer OpenSSL. Maybe bump the trousers version?
