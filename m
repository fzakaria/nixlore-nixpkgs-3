From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates primarily for Python 3.8 support
Date: Thu, 17 Oct 2019 09:14:49 +0000
Message-ID: <71222.c543084511@nixpkgs.nixlore.dev>
In-Reply-To: <71222@nixpkgs.nixlore.dev>
References: <71222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71222#issuecomment-543084511
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, it looks like wheel==41.4 is causing some issues:
```
      File "/nix/store/fam3daybpxbx7jnqxvi7hmr9zqqdf80v-python3.8-setuptools-41.4.0/lib/python3.8/site-packages/setuptools/_vendor/packaging/specifiers.py", line 594, in __init__
        specifiers = [s.strip() for s in specifiers.split(",") if s.strip()]
    AttributeError: 'SpecifierSet' object has no attribute 'split'
```
related issue https://github.com/ansible/molecule/issues/2350
