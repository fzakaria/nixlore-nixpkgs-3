From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 03 Mar 2019 14:11:23 +0000
Message-ID: <41340.c469026735@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-469026735
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a repro (for [this](https://github.com/NixOS/nixpkgs/pull/56608#issuecomment-468951008)) in Python on my Ubuntu 16.04 to confirm the 128KB limit for me:

```python
import os
import sys

# num_chars = 128000 # works
# num_chars = (2**16) # works
# num_chars = (2**17) # fails with E2BIG (Argument list too long)
# num_chars = (2**17 - 3) # works
num_chars = (2**17 - 2) # fails with E2BIG (Argument list too long)

sys.stdout.write("trying with " + str(num_chars) + " chars\n")

os.execve('/bin/true', [], {
  'x': 'a' * num_chars
})
```

This shows

```
trying with 131069 chars
```

and

```
trying with 131070 chars
OSError: [Errno 7] Argument list too long
```
