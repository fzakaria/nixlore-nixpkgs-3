From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] haskell: try to fix #41340
Date: Sun, 03 Mar 2019 14:10:07 +0000
Message-ID: <56608.c469026613@nixpkgs.nixlore.dev>
In-Reply-To: <56608@nixpkgs.nixlore.dev>
References: <56608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56608#issuecomment-469026613
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, I'm also very skeptical of your claim that it has to be under 128KB.

@matthewbauer I've made a repro in Python on my Ubuntu 16.04:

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

confirming the 128KB limit for me.

Can you try this too?
