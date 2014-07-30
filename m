From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add version 1.16
Date: Wed, 30 Jul 2014 17:04:33 +0000
Message-ID: <3401.c50646878@nixpkgs.nixlore.dev>
In-Reply-To: <3401@nixpkgs.nixlore.dev>
References: <3401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3401#issuecomment-50646878
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Oops, I forgot to rebuild `urlwatch` after rebasing to the current master... :)]

The problem is caused by 24ef871e6a1c858af3f9984a5b526c83b24520ed which inserts

``` python
import sys; sys.argv[0] = 'urlwatch'
```

before `urlwatch`'s docstring.
