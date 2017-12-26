From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.0 -> 0.21.2
Date: Tue, 26 Dec 2017 20:31:24 +0000
Message-ID: <33083.r85588275@nixpkgs.nixlore.dev>
In-Reply-To: <33083@nixpkgs.nixlore.dev>
References: <33083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33083#pullrequestreview-85588275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
src/libponyrt/lang/posix_except.c:63:33: error: unknown type name '_Unwind_Context'
   _Unwind_Exception* exception, _Unwind_Context* context)
                                 ^~~~~~~~~~~~~~~
src/libponyrt/lang/posix_except.c:40:13: error: 'set_registers' defined but not used [-Werror=unused-function]
 static void set_registers(struct _Unwind_Exception* exception,
             ^~~~~~~~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:783: build/release/obj/libponyrt/lang/posix_except.o] Error 1
builder for '/nix/store/ld5bya2yq9hpldjag2sjd112x7kz6ygr-ponyc-0.21.2.drv' failed with exit code 2
error: build of '/nix/store/ld5bya2yq9hpldjag2sjd112x7kz6ygr-ponyc-0.21.2.drv' failed
```
