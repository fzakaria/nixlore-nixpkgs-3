From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 16:04:16 +0000
Message-ID: <50873.c441072574@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441072574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=f9bbd301-2948-4820-9f3d-8389714beb07)

Attempted: openiscsi

Partial log (click to expand)
```
/build/source/usr/iscsid.c:355: undefined reference to `sd_notifyf'
iscsid.o: In function `set_state_to_ready':
/build/source/usr/iscsid.c:347: undefined reference to `sd_notify'
/build/source/usr/iscsid.c:343: undefined reference to `sd_notify'
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:68: iscsid] Error 1
make[1]: Leaving directory '/build/source/usr'
make: *** [Makefile:53: user] Error 2
builder for '/nix/store/f9r3visgnn98n87i84bdns8rmc6zfyn0-open-iscsi-2.0.877.drv' failed with exit code 2
error: build of '/nix/store/f9r3visgnn98n87i84bdns8rmc6zfyn0-open-iscsi-2.0.877.drv' failed
```
