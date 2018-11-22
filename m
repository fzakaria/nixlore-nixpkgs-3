From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 16:03:13 +0000
Message-ID: <50873.c441072337@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441072337
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=24b41ed3-acf7-4ddf-916b-082c38cbb15b)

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
builder for '/nix/store/fhj9cy6a2g63l6qs1z3ra0il4g1in9br-open-iscsi-2.0.877.drv' failed with exit code 2
error: build of '/nix/store/fhj9cy6a2g63l6qs1z3ra0il4g1in9br-open-iscsi-2.0.877.drv' failed
```
