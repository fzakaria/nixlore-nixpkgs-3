From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.31.0 -> ... -> 0.35.0
Date: Sun, 01 Sep 2019 06:52:51 +0000
Message-ID: <61203.c526892515@nixpkgs.nixlore.dev>
In-Reply-To: <61203@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203#issuecomment-526892515
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, fresh NixOS installation and ``nix-review`` I still got:
```
nix-shell:~/.cache/nix-review/pr-61203/results/certbot/bin]$ ./certbot 
Fatal Python error: initsite: Failed to import the site module
Traceback (most recent call last):
  File "/nix/store/5zx5pcjw349dyf0iybarq0l6a5p974kx-python3.7-setuptools-41.0.1/lib/python3.7/site-packages/site.py", line 73, in <module>
    __boot()
  File "/nix/store/5zx5pcjw349dyf0iybarq0l6a5p974kx-python3.7-setuptools-41.0.1/lib/python3.7/site-packages/site.py", line 26, in __boot
    import imp  # Avoid import loop in Python 3
  File "/nix/store/xw06hkwpxyjxil3d5h374imxp3qhkscq-python3-3.7.4/lib/python3.7/imp.py", line 27, in <module>
    import tokenize
  File "/nix/store/xw06hkwpxyjxil3d5h374imxp3qhkscq-python3-3.7.4/lib/python3.7/tokenize.py", line 33, in <module>
    import re
  File "/nix/store/xw06hkwpxyjxil3d5h374imxp3qhkscq-python3-3.7.4/lib/python3.7/re.py", line 143, in <module>
    class RegexFlag(enum.IntFlag):
AttributeError: module 'enum' has no attribute 'IntFlag'
```
