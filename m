From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evdi broken: /build/source/module/evdi_drv.h:23:10: fatal error: linux/reservation.h: No such file or directory
Date: Wed, 18 Dec 2019 14:18:38 +0000
Message-ID: <74698.c567050549@nixpkgs.nixlore.dev>
In-Reply-To: <74698@nixpkgs.nixlore.dev>
References: <74698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74698#issuecomment-567050549
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a fix with latest git:

https://github.com/DisplayLink/evdi/issues/172#issuecomment-561394805

I tried to apply it but I keep failing:

https://paste.simplylinux.ch/view/raw/19c815ab

```
make[2]: Leaving directory '/nix/store/ygf3gqgy6q4jshp6vsiw6m5mr6s1azkr-linux-4.19.89-dev/lib/modules/4.19.89/build'                                                                                                                         
make[1]: Leaving directory '/build/source/module'                                                                                                                                                                                            
CFLAGS="-I../module -Werror -Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers " make -C library                                                                                                   
make[1]: Entering directory '/build/source/library'                                                                                                                                                                                          
gcc -I../module -std=gnu99 -fPIC -I../module -Werror -Wextra -Wall -Wmissing-prototypes -Wstrict-prototypes -Wno-error=missing-field-initializers    -c -o evdi_lib.o evdi_lib.c                                                             
gcc evdi_lib.o -shared -Wl,-soname,libevdi.so.0 -o libevdi.so.1.6.4 -lc -lgcc                                                                                                                                                                
gcc evdi_lib.o -shared -Wl,-soname,libevdi.so.0 -o libevdi.so.1.6.4 -lc -lgcc                                                                                                                                                                
make[1]: Leaving directory '/build/source/library'                                                                                                                                                                                           
installing                                                                                                                                                                                                                                   
install: cannot stat 'library/libevdi.so': No such file or directory                                                                                                                                                                         
make[1]: Leaving directory '/build/source/library'                                                                                                                                                                                           
installing                                                                                                                                                                                                                                   
install: cannot stat 'library/libevdi.so': No such file or directory                                                                                                                                                                         
builder for '/nix/store/f2aiz3q9ivv49hczbhl45zbiaqqf69d8-evdi--git-2019-12-18.drv' failed with exit code 1                                                                                                                                   
cannot build derivation '/nix/store/i5cl2d7dr5icjvqjmjhmbn5kjhkj37ww-displaylink-5.2.14.drv': 1 dependencies couldn't be built                                                                                                               
cannot build derivation '/nix/store/lbdcfz984ckgvdk5iv4ikg6kdhr4yhr3-kernel-modules.drv': 1 dependencies couldn't be built                                                                                                                   
cannot build derivation '/nix/store/434j45swkm2z1pyc5726is3j6i3sspkj-linux-5.4.3-modules.drv': 1 dependencies couldn't be built 
```
