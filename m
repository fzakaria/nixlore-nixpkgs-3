From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix #65564
Date: Tue, 20 May 2025 07:18:42 +0000
Message-ID: <67968.rc2097170443@nixpkgs.nixlore.dev>
In-Reply-To: <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
References: <67968@nixpkgs.nixlore.dev> <67968.patch.b52dfd300709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67968#discussion_r2097170443
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -184,6 +195,11 @@ in stdenv.mkDerivation {
>  
>    preFixup = optionalString (!headless) ''
>      wrapQtApp $out/bin/VirtualBox
> +  ''
> +  # If hardening is disabled, wrap the VirtualBoxVM binary instead of patching
> +  # the source code (see postPatch).

I wonder what is meant by "see postPatch" because 

```nix
 postPatch = ''
    sed -i -e 's|/sbin/ifconfig|${nettools}/bin/ifconfig|' \
      src/VBox/HostDrivers/adpctl/VBoxNetAdpCtl.cpp
  '';
```
(see above)
does not seem to have to do anything with graphics.
