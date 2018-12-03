From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Mon, 03 Dec 2018 19:10:55 +0000
Message-ID: <47678.c443831956@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443831956
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both coreutils and patch are failing for me, but this looks promising https://github.com/Homebrew/homebrew-core/commit/440b9e7bc457af83687843fea84a9f80f9642283. Looks like we didn't run into that yet because we keep the sdk versions stable.

```
Undefined symbols for architecture x86_64:
  "_renameatx_np", referenced from:
      _renameat2 in libpatch.a(renameat2.o)
ld: symbol(s) not found for architecture x86_64
```
