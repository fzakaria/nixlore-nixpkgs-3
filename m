From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox fails on Unstable to build
Date: Sun, 01 Oct 2017 11:42:35 +0000
Message-ID: <29982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29982
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have VBox and Extensions in my configuration.nix. It fails to build now on unstable
```
checking for getc_unlocked... yes
checking for getcwd... yes       
checking for getegid... yes      
checking for geteuid... yes      
checking for getgid... yes       
checking for getuid... yes       
checking for mempcpy... yes      
checking for munmap... yes       
checking for putenv... yes       
checking for setenv... yes       
checking for setlocale... yes    
checking for stpcpy... yes       
checking for strcasecmp... yes   
checking for strdup... yes       
checking for strtoul... yes      
checking for tsearch... yes      
checking for __argz_count... yes 
checking for __argz_stringify... yes                              
checking for __argz_next... yes  
checking for __fsetlocking... yes
checking for iconv... yes        
checking for iconv declaration... install-shextern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking for nl_langinfo and CODESET... tar: Skipping to next header                                                                 

bzip2: Data integrity error when decompressing.                   
        Input file = (stdin), output file = (stdout)              

It is possible that the compressed file(s) have become corrupted. 
You can use the -tvv option to test integrity of such files.      

You can use the `bzip2recover' program to attempt to recover      
data from undamaged sections of corrupted files.                  

tar: Child returned status 2     
tar: Error is not recoverable: exiting now                        
do not know how to unpack source archive /nix/store/r9pdz70s6rjn1w8zm6sncgg2l6mwys6p-VirtualBox-5.1.26.tar.bz2                       
builder for ‘/nix/store/0ipjp7m8758c517g661a17fssvffxwpb-virtualbox-5.1.26.drv’ failed with exit code 1                              
cannot build derivation ‘/nix/store/nwz38h1zm19gm3rr27mf7i66v2v3hda5-nixos-system-subi-18.03pre116572.9824ca6975.drv’: 1 dependencies couldn't be built
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre116347.272c0bf88c (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre116572.9824ca6975"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29982
