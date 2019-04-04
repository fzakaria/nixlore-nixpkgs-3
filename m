From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Thu, 04 Apr 2019 17:51:08 +0000
Message-ID: <58056.c479998394@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-479998394
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is `master` right now:
```
$ git grep ac_cv_func_malloc_0_nonnull 
pkgs/development/libraries/geoip/default.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/libraries/ldns/default.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/libraries/libmodbus/default.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/libraries/libomxil-bellagio/default.nix:    stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "ac_cv_func_malloc_0_nonnull=yes" ];
pkgs/development/libraries/opendkim/default.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/tools/parsing/flex/2.5.35.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/tools/parsing/flex/2.6.1.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/tools/parsing/flex/default.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/development/tools/profiling/EZTrace/default.nix:    export ac_cv_func_malloc_0_nonnull=yes
pkgs/os-specific/linux/lvm2/default.nix:    "ac_cv_func_malloc_0_nonnull=yes"
pkgs/os-specific/linux/procps-ng/default.nix:    [ "ac_cv_func_malloc_0_nonnull=yes"
pkgs/os-specific/linux/psmisc/default.nix:    export ac_cv_func_malloc_0_nonnull=yes
pkgs/tools/networking/autossh/default.nix:    export ac_cv_func_malloc_0_nonnull=yes
```
some of those are my fault, but should they all be changed or maybe moved into `stdenv`?
