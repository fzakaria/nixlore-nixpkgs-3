From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rw: init at 1.0
Date: Thu, 19 Apr 2018 12:53:39 +0000
Message-ID: <39150.c382723011@nixpkgs.nixlore.dev>
In-Reply-To: <39150@nixpkgs.nixlore.dev>
References: <39150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39150#issuecomment-382723011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39150&attempt_id=32ce32cd-530a-4af9-8cea-0bc9f6b75b07)

Attempted: rw

Partial log (click to expand)
```
rw.c:281:17: error: use of undeclared identifier 'CLOCK_MONOTONIC'
                clock_gettime(CLOCK_MONOTONIC, &now);
                              ^
rw.c:551:16: error: use of undeclared identifier 'CLOCK_MONOTONIC'
        clock_gettime(CLOCK_MONOTONIC, &start);
                      ^
1 warning and 3 errors generated.
make: *** [<builtin>: rw] Error 1
builder for '/nix/store/nf9sqg96d90fvj1pl8h4g9z2744vs9fm-rw-1.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/nf9sqg96d90fvj1pl8h4g9z2744vs9fm-rw-1.0.drv' failed
```
