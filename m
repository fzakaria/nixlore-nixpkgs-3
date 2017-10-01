From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VBox on Nixos-Unstable-Small broken
Date: Sun, 01 Oct 2017 17:37:33 +0000
Message-ID: <29991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29991
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixos-Unstable channel hasn't been updated for 3 days and I still encounter the gjc error when trying to get pdftk, so I thought I might give nixos-unstable-small a chance since it was updated just a few hours ago. Anyway, it fails to build vbox (with extension package):
```
VBOX_GCC_Wno-unused-parameter ?= -Wno-unused-parameter            
VBOX_GCC_Wno-language-extension-token ?=                          
VBOX_GCC_Wno-extended-offsetof ?=                                 
VBOX_GCC_Wno-gnu-folding-constant ?=                              
VBOX_GCC_Wno-return-type-c-linkage ?=                             
VBOX_GCC_Wno-string-plus-int ?=  
VBOX_GCC_Wno-nested-anon-types ?=                                 
ifneq ($(VBOX_GCC_VERSION_CXX),) 
 ifneq ($(int-ge $(VBOX_GCC_VERSION_CXX),40800),)                 
  VBOX_GCC_std ?= -std=c++11     
 else ifneq ($(int-ge $(VBOX_GCC_VERSION_CXX),40600),)            
  VBOX_GCC_std ?= -std=c++0x     
 endif                           
endif                            
VBOX_GCC_pipe                  ?= -pipe                           
VBOX_PATH_GCC_INCS             ?= /nix/store/3l2y3sfq8nmmf1k1wkn0jldsvl6zmbya-gcc-6.4.0/lib/gcc/x86_64-unknown-linux-gnu/6.4.0/include
VBOX_GCC32_PATH_CC             ?= /nix/store/d681jqgfbc1hfpywvafrhj0sal8qs0yy-gcc-wrapper-6.4.0/bin/gcc                              
VBOX_GCC32_PATH_CXX            ?= /nix/store/d681jqgfbc1hfpywvafrhj0sal8qs0yy-gcc-wrapper-6.4.0/bin/g++                              
VBOX_GCC32_VERSION_CC          ?= $(int-add $(int-mul 10000, 6), $(int-mul 100, $(firstword 4 0)), $(firstword 0 0))                 
VBOX_GCC32_VERSION_CXX         ?= $(int-add $(int-mul 10000, 6), $(int-mul 100, $(firstword 4 0)), $(firstword 0 0))                 
VBOX_GCC32_LIBGCC              ?= /nix/store/3l2y3sfq8nmmf1k1wkn0jldsvl6zmbya-gcc-6.4.0/lib/gcc/x86_64-unknown-linux-gnu/6.4.0/32/libgcc.a
VBOX_GCC32_Wno-variadic-macros ?= -Wno-variadic-macros            
# debug: TOOL_YASM_AS="yasm"     
VBOX_YASM_Wno-segreg-in-64bit  ?=                                 
VBOX_NASM_allow_64_bit         ?= --allow-64-bit                  
VBOX_LD_HAS_LIBXCB             ?=                                 
VBOX_HAVE_FLEX    ?=             
VBOX_HAVE_BISON   ?=             
VBOX_HAVE_XMLLINT ?= /nix/store/7v9zwsjr8y31r0qfah9qdkkcsg9ignzi-libxml2-2.9.5-bin/bin/xmllint                                       
=========== END OF /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/DynamicConfig.kmk =========      
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/version-stamp-raw-api-5.1.26-2017-Oracle_Corporation-Oracle_VM_VirtualBox-5_1--nix
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/version-generated.h              
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/version-generated.mk             
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/product-generated.h              
kBuild: Generating /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/package-generated.h              
build debug: VBOX_WITH_NO_GCC_WARNING_POLICY is enabled           
/tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/kBuild/sdks/LIBSDL.kmk:67: kBuild: PATH_SDK_LIBSDL couldn't be determined!  
kBuild: Pass - Build Programs    
kBuild: Compiling bin2c - /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/src/bldprogs/bin2c.c                              
kBuild: Linking bin2c            
collect2: fatal error: ld terminated with signal 11 [Segmentation fault]                                                             
compilation terminated.          
kmk: *** [/tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/obj/bin2c/bin2c] Error 1                  
The failing command:             
@g++                  -m64   -o /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/obj/bin2c/bin2c /tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/obj/bin2c/bin2c.o     -lpthread   -lm   -lrt   -ldl 
kmk: *** Deleting file `/tmp/nix-build-virtualbox-5.1.26.drv-0/VirtualBox-5.1.26/out/linux.amd64/release/obj/bin2c/bin2c'            
builder for ‘/nix/store/3gxnvsnl27v82ksnyjfr9sk6x387dwix-virtualbox-5.1.26.drv’ failed with exit code 2                              
cannot build derivation ‘/nix/store/wwiy6ga0abmx06zjgclvjy7dvn3vlny1-nixos-system-subi-18.03pre117009.f1e1046f92.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wwiy6ga0abmx06zjgclvjy7dvn3vlny1-nixos-system-subi-18.03pre117009.f1e1046f92.drv’ failed 
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre116347.272c0bf88c (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre117009.f1e1046f92"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29991
