From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple application with haskell and sdl2 segfaults
Date: Tue, 06 Nov 2018 10:10:20 +0000
Message-ID: <39965.c436199688@nixpkgs.nixlore.dev>
In-Reply-To: <39965@nixpkgs.nixlore.dev>
References: <39965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39965#issuecomment-436199688
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Its just a wild guess: Did you use the same channel when running the script from https://github.com/NixOS/nixpkgs/issues/39965#issuecomment-386916408, as you used for your nixos installation?

I only had the error message you cite, when using non-nixos and then I needed to provide the following libraries from my system:
```
./dri/i965_dri.so
./libGL.so.1
./libdrm_intel.so.1
./libGL.so.1.2.0
./libdrm_intel.so.1.0.0
```

So maybe you could check wether the runtime closure of your X uses the same libGL as the runtime closure of your program. For me this was
```
nix-store -qR $(readlink $(which X)) | grep -i libgl
```
and
```
nix-store -qR $(readlink result) | grep -i libgl
```
issued in the directory, where I used `nix-build` to build the program. And see if the paths for libGL match.
