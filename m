From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Wed, 29 Apr 2020 13:19:53 +0000
Message-ID: <85951.c621199816@nixpkgs.nixlore.dev>
In-Reply-To: <85951@nixpkgs.nixlore.dev>
References: <85951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-621199816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the kernel builds:

```
nix-build -A linux_5_5
[…]
DEPMOD  5.5.19
rsync: failed to set permissions on "/nix/store/v1q8m9vsvjhc5zp0rdrzq62lhbqyddz5-linux-5.5.19-dev/lib/modules/5.5.19/source/.COPYING.5uJvZC": Function not implemented (38)
rsync: failed to set permissions on "/nix/store/v1q8m9vsvjhc5zp0rdrzq62lhbqyddz5-linux-5.5.19-dev/lib/modules/5.5.19/source/.CREDITS.ZjYYtD": Function not implemented (38)
```

After a `git revert c5f602f5b764ac6ee8e1e0c1b1b3ead88c381da7 c5e3472e2072ed0998571ce3961b8df65e2862cc  efdb29597a76c526dc0d9a55f8adf2ec5c33b0ee`, it works again.
