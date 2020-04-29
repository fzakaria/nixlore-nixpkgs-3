From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: do not depend on systemd indirectly
Date: Wed, 29 Apr 2020 13:08:14 +0000
Message-ID: <86208.c621192375@nixpkgs.nixlore.dev>
In-Reply-To: <86208@nixpkgs.nixlore.dev>
References: <86208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86208#issuecomment-621192375
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the following output:

```
rsync: failed to set permissions on "/nix/store/v1q8m9vsvjhc5zp0rdrzq62lhbqyddz5-linux-5.5.19-dev/lib/modules/5.5.19/source/.COPYING.5uJvZC": Function not implemented (38)
rsync: failed to set permissions on "/nix/store/v1q8m9vsvjhc5zp0rdrzq62lhbqyddz5-linux-5.5.19-dev/lib/modules/5.5.19/source/.CREDITS.ZjYYtD": Function not implemented (38)
```

Reverting d103dc49986ed4c7a242a832d4f74a85062e2395 (this PR) didn't help - so I don't think it's caused by this PR. Maybe it's https://github.com/NixOS/nixpkgs/pull/85951, but need to bisect further to say for sure.
