From: "christopher-l" <christopher-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: init at 2.12.0
Date: Thu, 09 Jun 2016 23:54:39 +0000
Message-ID: <16095.c225060279@nixpkgs.nixlore.dev>
In-Reply-To: <16095@nixpkgs.nixlore.dev>
References: <16095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16095#issuecomment-225060279
X-GitHub-Login: christopher-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I tried to do it, but I'm not entirely sure I got it right.

I tried setting `nix.useChroot = true;` and building with

```
nix-env -iA -f nixpkgs gmsh --option build-use-chroot true --option use-binary-caches false
```

but it would always just reinstall the pre-built package. So I deleted it from my store and built it again with the above options. That worked.

Is that how one should do it? Does a package know if it was built using chroot or will a previously built package always be used?

P.S. I'll be away for the weekend, so never mind some silence on my end.
