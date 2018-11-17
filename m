From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exiv2: 0.26.x -> 0.27.x
Date: Sat, 17 Nov 2018 14:17:44 +0000
Message-ID: <50496.c439620395@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496#issuecomment-439620395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50496&attempt_id=9ea77c72-a775-47ef-96c5-ea86120e6ad4)

Attempted: python36Packages.py3exiv2, gegl_0_4

Partial log (click to expand)
```
     BasicError<charT>::BasicError(ErrorCode code)
     ^~~~~~~~~~~~~~~~~
/nix/store/4x4nq2z6n0ghzgp21fmp2a56vqp4l00v-exiv2-0.27-rc1-dev/include/exiv2/error.hpp:336:5: note:   candidate expects 1 argument, 2 provided
/nix/store/4x4nq2z6n0ghzgp21fmp2a56vqp4l00v-exiv2-0.27-rc1-dev/include/exiv2/error.hpp:263:11: note: candidate: Exiv2::BasicError<char>::BasicError(const Exiv2::BasicError<char>&)
     class BasicError : public AnyError {
           ^~~~~~~~~~
/nix/store/4x4nq2z6n0ghzgp21fmp2a56vqp4l00v-exiv2-0.27-rc1-dev/include/exiv2/error.hpp:263:11: note:   candidate expects 1 argument, 2 provided
error: command 'gcc' failed with exit status 1
builder for '/nix/store/pi4kcr556zkcqj0ldc39qh2md7aikbyq-python3.6-py3exiv2-0.4.0.drv' failed with exit code 1
error: build of '/nix/store/h316cib1jg9nmccvfkfw81sjsqxpmcvc-gegl-0.4.12.drv', '/nix/store/pi4kcr556zkcqj0ldc39qh2md7aikbyq-python3.6-py3exiv2-0.4.0.drv' failed
```
