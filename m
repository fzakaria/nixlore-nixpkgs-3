From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VBox fails to build on 18.03 - complains about pgsql
Date: Wed, 27 Sep 2017 19:03:16 +0000
Message-ID: <29870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29870
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since yesterday, VBox with extension package fails to build.

### Steps to reproduce

Add to configuration.nix
```
    # Enable Virtualbox
    virtualisation.virtualbox.host.enable = true;
    boot.kernelPackages = pkgs.linuxPackages // {
        virtualbox = pkgs.linuxPackages.virtualbox.override {
            enableExtensionPack = true;
            pulseSupport = true;
        };
    };
    nixpkgs.config.virtualbox.enableExtensionPack = true;
```
And then try to --upgrade
```
kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/asn1/asn1-ut-string-decode.cpp
config.status: executing default commands                         
make[3]: Entering directory '/tmp/nix-build-gcj-6.4.0.drv-0/build/libiberty'                                                         
if [ x"-fpic" != x ] && [ ! -d pic ]; then \                      
  mkdir pic; \                   
else true; fi                    
touch stamp-picdir               
if [ x"" != x ] && [ ! -d noasan ]; then \                        
  mkdir noasan; \                
else true; fi                    
touch stamp-noasandir            
if [ x"-fpic" != x ]; then \     
  gcc -c -DHAVE_CONFIG_H -g  -I. -I../../gcc-6.4.0/libiberty/../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -pedantic  -D_GNU_SOURCE -fpic ../../gcc-6.4.0/libiberty/regex.c -o pic/regex.o; \
else true; fi                    
yes                              
checking for waitpid... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/asn1/asn1-ut-time.cpp
yes                              
checking for sigaction... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/asn1/asn1-ut-time-decode.cpp
yes                              
checking for getpriority... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/adler32.cpp
kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/crc32.cpp
yes                              
checking for setpriority... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/crc32c.cpp
kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/crc64.cpp
kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/alt-md2.cpp
yes                              
checking for wait3... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/alt-md5.cpp
kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/alt-sha1.cpp
yes                              
checking for wait4... if [ x"" != x ]; then \                     
  gcc -c -DHAVE_CONFIG_H -g  -I. -I../../gcc-6.4.0/libiberty/../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -pedantic  -D_GNU_SOURCE -fpic  ../../gcc-6.4.0/libiberty/regex.c -o noasan/regex.o; \
else true; fi                    
gcc -c -DHAVE_CONFIG_H -g  -I. -I../../gcc-6.4.0/libiberty/../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -pedantic  -D_GNU_SOURCE ../../gcc-6.4.0/libiberty/regex.c -o regex.o
yes                              
checking for sigprocmask... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/alt-sha256.cpp
yes                              
checking for sigwaitinfo... yes  
checking for sigtimedwait... kBuild: Compiling RuntimeBldProg - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/VBox/Runtime/common/checksum/alt-sha512.cpp
yes                              
checking for siginfo_t... yes    
checking whether to enable PDO support... yes                     
checking for PDO_DBLIB support via FreeTDS... no                  
checking for Firebird support for PDO... no                       
checking for MySQL support for PDO... yes                         
checking for MySQL UNIX socket location... no                     
checking for mysql_config... /nix/store/3qmydxbzx7wvs759gslm744bqzp6zaq4-mariadb-client-10.1.25-dev/bin/mysql_config                 
checking for mysql_commit in -lmysqlclient_r... yes               
checking for PDO includes... checking for PDO includes... /tmp/nix-build-php-7.1.8.drv-0/php-7.1.8/ext                               
checking Oracle OCI support for PDO... no                         
checking for ODBC v3 support for PDO... no                        
checking for PostgreSQL support for PDO... yes                    
checking for pg_config... not found                               
configure: error: Cannot find libpq-fe.h. Please specify correct PostgreSQL installation path                                        
builder for ‘/nix/store/p6ni55z6kvl0k12zhwi97lqvm5s5z7cz-php-7.1.8.drv’ failed with exit code 1                                      
cannot build derivation ‘/nix/store/ycg134yhi9xal223687rqdzf8p087d8s-httpd.conf.drv’: 1 dependencies couldn't be built               
cannot build derivation ‘/nix/store/s1p5d8va30lmf6d2jciph0xzl14wgg2w-php.ini.drv’: 1 dependencies couldn't be built                  
cannot build derivation ‘/nix/store/2c9k874mbn2ym8qb892cyia0fpw83nd5-system-path.drv’: 1 dependencies couldn't be built              
cannot build derivation ‘/nix/store/g0xv2qj5amiq97lflr5fwa54xxb1h1pm-nixos-system-subi-18.03pre116475.d757d8142e.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/g0xv2qj5amiq97lflr5fwa54xxb1h1pm-nixos-system-subi-18.03pre116475.d757d8142e.drv’ failed                 
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

18.03pre116347.272c0bf88c (Impala)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.15

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"18.03pre116475.d757d8142e"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29870
