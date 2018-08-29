From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 22:22:24 +0000
Message-ID: <45727.rc213853460@nixpkgs.nixlore.dev>
In-Reply-To: <45727.patch.d159baac684b@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev> <45727.patch.d159baac684b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#discussion_r213853460
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -6,7 +6,7 @@
>  , storeDir ? "/nix/store"
>  , stateDir ? "/nix/var"
>  , confDir ? "/etc"
> -, withLibseccomp ? libseccomp.meta.available, libseccomp
> +, withLibseccomp ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isRiscV, libseccomp # RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50

We could do

```nix
{ ...
, withLibseccomp ? stdenv.hostPlatform.isLinux && libseccomp.meta.available
}:

# RISC-V support in progress https://github.com/seccomp/libseccomp/pull/50
assert stdenv.hostPlatform.isLinux && !libseccomp.meta.available 
  -> stdenv.hostPlatform.isRiscV;

# Useless on other platforms
assert withLibseccomp -> stdenv.hostPlatform.isLinux;
```

This precisely formalizes:

> Libseccomp SHOULD be used on Linux where possible. If we are on linux other than RISC-V libseccomp MUST be available, to ensure we only don't use it intentionally, never automatically. If we are not on Linux we MUST NOT try to depend on libseccomp; even if it could somehow be built for us, we wouldn't know how to use it and we wouldn't want to pretend otherwise.
