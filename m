From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig: failure to build
Date: Tue, 07 Aug 2018 19:00:05 +0000
Message-ID: <42660.c411165426@nixpkgs.nixlore.dev>
In-Reply-To: <42660@nixpkgs.nixlore.dev>
References: <42660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42660#issuecomment-411165426
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer, indeed, sorry, I was a bit too hasty.

```
/build/source/driver/ppm_events.c:258:72: warning: passing argument 3 of 'sock->ops->getname' makes integer from pointer without a cast [-Wint-conversion]
       err = sock->ops->getname(sock, (struct sockaddr *)&peer_address, &peer_address_len, 1);
                                                                        ^
/build/source/driver/ppm_events.c:258:72: note: expected 'int' but argument is of type 'int *'
/build/source/driver/ppm_events.c:258:13: error: too many arguments to function 'sock->ops->getname'
       err = sock->ops->getname(sock, (struct sockaddr *)&peer_address, &peer_address_len, 1);
             ^~~~

...

/build/source/driver/ppm_events.c:1123:11: error: too many arguments to function 'sock->ops->getname'
     err = sock->ops->getname(sock, (struct sockaddr *)&peer_address, &peer_address_len, 1);
           ^~~~
make[7]: *** [/nix/store/ky2fknnp4pb711cmscaxmx6gd32mlnb0-linux-4.17.3-dev/lib/modules/4.17.3/source/scripts/Makefile.build:312: /build/source/driver/ppm_events.o] Error 1
make[6]: *** [/nix/store/ky2fknnp4pb711cmscaxmx6gd32mlnb0-linux-4.17.3-dev/lib/modules/4.17.3/source/Makefile:1571: _module_/build/source/driver] Error 2
make[5]: *** [Makefile:146: sub-make] Error 2
make[4]: *** [Makefile:24: __sub-make] Error 2
make[3]: *** [Makefile:9: all] Error 2
make[2]: *** [driver/CMakeFiles/driver.dir/build.make:58: driver/CMakeFiles/driver] Error 2
make[1]: *** [CMakeFiles/Makefile2:89: driver/CMakeFiles/driver.dir/all] Error 2
```
