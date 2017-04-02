From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [FYI] pykde4 broken on master
Date: Sun, 02 Apr 2017 07:43:23 +0000
Message-ID: <24548.c290970513@nixpkgs.nixlore.dev>
In-Reply-To: <24548@nixpkgs.nixlore.dev>
References: <24548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24548#issuecomment-290970513
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind what I wrote here before. I was testing on another branch.

The error message when building:
```
$ nix-build -A kde4.pykde4
...
In file included from /tmp/nix-build-pykde4-4.14.3.drv-0/pykde4-4.14.3/sip/kio/kabstractfilemodule.sip:40:0,
                 from /tmp/nix-build-pykde4-4.14.3.drv-0/pykde4-4.14.3/build/sip/kio/sipkiopart6.cpp:7:
/nix/store/pxdw3jldzkyk5ddkl9jh2j0ss5xavmr8-kdelibs-4.14.30/include/kautomount.h: In destructor 'virtual sipKAutoUnmount::~sipKAutoUnmount()':
/nix/store/pxdw3jldzkyk5ddkl9jh2j0ss5xavmr8-kdelibs-4.14.30/include/kautomount.h:105:5: error: 'KAutoUnmount::~KAutoUnmount()' is private
     ~KAutoUnmount();
     ^
/tmp/nix-build-pykde4-4.14.3.drv-0/pykde4-4.14.3/build/sip/kio/sipkiopart6.cpp:2185:7: error: within this context
 class sipKAutoUnmount : public  ::KAutoUnmount
       ^
/tmp/nix-build-pykde4-4.14.3.drv-0/pykde4-4.14.3/build/sip/kio/sipkiopart6.cpp: At global scope:
/tmp/nix-build-pykde4-4.14.3.drv-0/pykde4-4.14.3/build/sip/kio/sipkiopart6.cpp:14365:2: note: synthesized method 'virtual sipKAutoUnmount::~sipKAutoUnmount()' first required here 
 };
  ^
make[2]: *** [CMakeFiles/python_module_PyKDE4_kio.dir/build.make:336: CMakeFiles/python_module_PyKDE4_kio.dir/sip/kio/sipkiopart6.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:306: CMakeFiles/python_module_PyKDE4_kio.dir/all] Error 2
make: *** [Makefile:124: all] Error 2
builder for ‘/nix/store/pafv0nfsbh5dmp9sa5qcmjf2iz9f0182-pykde4-4.14.3.drv’ failed with exit code 2
error: build of ‘/nix/store/pafv0nfsbh5dmp9sa5qcmjf2iz9f0182-pykde4-4.14.3.drv’ failed
```
