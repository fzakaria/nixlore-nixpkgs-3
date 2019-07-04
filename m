From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.11.1 -> 2.11.2
Date: Thu, 04 Jul 2019 21:20:29 +0000
Message-ID: <64271.c508578480@nixpkgs.nixlore.dev>
In-Reply-To: <64271@nixpkgs.nixlore.dev>
References: <64271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64271#issuecomment-508578480
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking the time to run those tests! I can't reproduce the failure, at least not when running that one test in isolation. Can you?

```
nix-build -E 'with (import ./. {}); sage.tests.override { files = [ "src/sage/matrix/matrix_space.py" ];}'
```

Also the whole log for `/nix/store/g69h2ad1xxwmw10i0bigq9fiqgf1wzmw-sage-tests-8.8.drv` would be useful.
