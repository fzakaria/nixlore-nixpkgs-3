From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Thu, 22 Oct 2020 09:25:29 +0000
Message-ID: <70474.c714360025@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-714360025
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very glad to see progress here, a team of 2-3 people would be much more sustainable. One tip that is very useful for bisecting: Use

```
nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/interfaces/sagespawn.pyx" ]; }'
```

To only run the tests for a single file instead of the whole test suite.
