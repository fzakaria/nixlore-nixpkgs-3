From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhub: re-enable sqlite plugin / fix aarch64 build
Date: Sun, 07 Oct 2018 21:43:45 +0000
Message-ID: <48021.c427689585@nixpkgs.nixlore.dev>
In-Reply-To: <48021@nixpkgs.nixlore.dev>
References: <48021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48021#issuecomment-427689585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48021&attempt_id=a8c098f4-700d-49d1-be2b-d615390604e1)

Attempted: uhub

Partial log (click to expand)
```
                 from /build/uhub-0.5.0/src/uhub.h:28,
                 from /build/uhub-0.5.0/autotest/test_commands.tcc:1,
                 from /build/uhub-0.5.0/autotest/test.c:47:
/nix/store/sfn26s5v25ij5dpm25wai61kzn1qib3d-glibc-2.27-dev/include/string.h:136:12: note: in a call to function 'strcmp' declared here
 extern int strcmp (const char *__s1, const char *__s2)
            ^~~~~~
make[1]: *** [CMakeFiles/Makefile2:224: CMakeFiles/test.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/3qg30r1n0spprdvipnm8si0grd7v2wca-uhub-0.5.0.drv' failed with exit code 2
error: build of '/nix/store/3qg30r1n0spprdvipnm8si0grd7v2wca-uhub-0.5.0.drv' failed
```
