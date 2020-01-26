From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Sun, 26 Jan 2020 14:51:48 +0000
Message-ID: <78319.c578508803@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#issuecomment-578508803
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could one put `data.zip` somewhere in `$out/share` (or somewhere else) and have `$out/bin/VVVVVV` be a wrapper that calls the executable with a different `argv[0]`?

```bash
#! ${bash}/bin/bash

exec -a $out/share/.../VVVVVV .VVVVV-unwrapped
```

Something like that.
