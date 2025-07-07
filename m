From: "pkel" <pkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Mon, 07 Jul 2025 05:42:42 +0000
Message-ID: <85336.c3043545575@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-3043545575
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Python. Something like this:

`bcrypt-wrapper.py`:
```python
# /// script
# requires-python = ">=3.8"
# dependencies = [
#   "bcrypt >= 4.3.0",
# ]
# ///

import sys
import bcrypt

input = sys.argv[0].encode("utf-8")
hashed = bcrypt.hashpw(input, bcrypt.gensalt())
print(hashed.decode())
```

Then `uv run brcrypt-wrapper.py "test123"`.
