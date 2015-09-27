From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 0.12.7 -> 4.1.0
Date: Sun, 27 Sep 2015 15:43:25 +0000
Message-ID: <9941.c143569503@nixpkgs.nixlore.dev>
In-Reply-To: <9941@nixpkgs.nixlore.dev>
References: <9941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9941#issuecomment-143569503
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Hmm. It can't apply `no-xcode.patch` properly.

```
applying patch /nix/store/w9f0cqmzjgpdcyfqaihzf80bdwn7x4xg-no-xcode.patch
patching file tools/gyp/pylib/gyp/xcode_emulation.py
Hunk #1 succeeded at 446 (offset 144 lines).
Hunk #2 succeeded at 579 (offset 152 lines).
Hunk #3 succeeded at 835 with fuzz 2 (offset 153 lines).
Hunk #4 succeeded at 1043 (offset 169 lines).
Hunk #5 FAILED at 1033.
1 out of 5 hunks FAILED -- saving rejects to file tools/gyp/pylib/gyp/xcode_emulation.py.rej
builder for ‘/nix/store/6q1crv6yd4i5bdq8adlg38jh7xyn08yv-nodejs-4.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/6q1crv6yd4i5bdq8adlg38jh7xyn08yv-nodejs-4.1.0.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```

With nixpkgs `6070cd0`.

Edit: I think I fixed it. Compiling now, will be back in a few hours :(.
