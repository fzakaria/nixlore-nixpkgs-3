From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3 distutils patch maintenance
Date: Tue, 03 Jul 2018 17:53:09 +0000
Message-ID: <42925.c402241598@nixpkgs.nixlore.dev>
In-Reply-To: <42925@nixpkgs.nixlore.dev>
References: <42925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42925#issuecomment-402241598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42925&attempt_id=dca99e8c-000e-4271-ad93-fe4c273eda18)

Attempted: python36, python37

Partial log (click to expand)
```
    if (openpty(&master_fd, &slave_fd, NULL, NULL, NULL) != 0)
        ^
./Modules/posixmodule.c:6018:11: error: implicit declaration of function 'forkpty' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
    pid = forkpty(&master_fd, NULL, NULL, NULL);
          ^
./Modules/posixmodule.c:6018:11: warning: this function declaration is not a prototype [-Wstrict-prototypes]
2 warnings and 2 errors generated.
make: *** [Makefile:1793: Modules/posixmodule.o] Error 1
builder for '/nix/store/1mpwdflyqkmkjxknpkzfp53q2hkz4hd2-python3-3.7.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/1mpwdflyqkmkjxknpkzfp53q2hkz4hd2-python3-3.7.0.drv' failed
```
