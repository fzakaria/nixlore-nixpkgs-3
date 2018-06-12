From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Tue, 12 Jun 2018 18:33:16 +0000
Message-ID: <34231.c396690340@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-396690340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34231&attempt_id=0cd933e9-632b-48ce-81d1-d31459973112)

Attempted: python37

Partial log (click to expand)
```
    if (openpty(&master_fd, &slave_fd, NULL, NULL, NULL) != 0)
        ^
./Modules/posixmodule.c:6234:11: error: implicit declaration of function 'forkpty' is invalid in C99 [-Werror,-Wimplicit-function-declaration]
    pid = forkpty(&master_fd, NULL, NULL, NULL);
          ^
./Modules/posixmodule.c:6234:11: warning: this function declaration is not a prototype [-Wstrict-prototypes]
2 warnings and 2 errors generated.
make: *** [Makefile:1793: Modules/posixmodule.o] Error 1
builder for '/nix/store/7lmwg1sb2b0gvkg5xmam08kx2sjcx8s5-python3-3.7.0b4.drv' failed with exit code 2
error: build of '/nix/store/7lmwg1sb2b0gvkg5xmam08kx2sjcx8s5-python3-3.7.0b4.drv' failed
```
