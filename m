From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i7z: do not build the GUI by default
Date: Tue, 15 May 2018 04:54:10 +0000
Message-ID: <40540.c389042380@nixpkgs.nixlore.dev>
In-Reply-To: <40540@nixpkgs.nixlore.dev>
References: <40540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40540#issuecomment-389042380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40540&attempt_id=b85d304e-2086-4bbd-b29d-3626472b2206)

Attempted: i7z

Partial log (click to expand)
```
     asm volatile ("mov %%ebx, %%edi;" // save ebx (for PIC)
     ^~~
helper_functions.c:96:5: error: output number 1 not directly addressable
helper_functions.c:96:5: error: unknown register name 'edi' in 'asm'
     asm volatile ("mov %%ebx, %%edi;" // save ebx (for PIC)
     ^~~
helper_functions.c:96:5: error: output number 1 not directly addressable
make: *** [<builtin>: helper_functions.o] Error 1
builder for '/nix/store/1r4k62rqhgzpg05g737si728b8amf71j-i7z-0.27.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/1r4k62rqhgzpg05g737si728b8amf71j-i7z-0.27.2.drv' failed
```
