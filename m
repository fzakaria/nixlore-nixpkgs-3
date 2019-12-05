From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel generate-config.pl: Show all errors, not just the first
Date: Thu, 05 Dec 2019 13:11:44 +0000
Message-ID: <75041.c562122853@nixpkgs.nixlore.dev>
In-Reply-To: <75041@nixpkgs.nixlore.dev>
References: <75041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75041#issuecomment-562122853
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any example on how to test the PR ?

You can configure

```
  boot.kernelPatches = [{
    name = "dummy";
    patch = null;
    extraConfig = ''
      A_WHOLE y
      LOT_OF y
      NONSENSE_OPTIONS y
    '';
  }];
```

in `/etc/nixos/configuration.nix` and observe that `nixos-rebuild build` gives you all three errors (as well as a handful of warnings that should probably also be fixed…), rather than just one:

```
error: unused option: A_WHOLE
warning: unused option: CIFS_ACL
warning: unused option: DEBUG_STACKOVERFLOW
warning: unused option: EXT4_ENCRYPTION
warning: unused option: F2FS_FS_ENCRYPTION
warning: option not set correctly: INET_TCP_DIAG (wanted 'm', got 'y')
warning: unused option: LDM_PARTITION
error: unused option: LOT_OF
error: unused option: NONSENSE_OPTIONS
warning: unused option: SECURITY_SELINUX_BOOTPARAM_VALUE
builder for '/nix/store/hdi6ad5mghcb8amvq329daqd5ikbyfgw-linux-config-5.4.1.drv' failed with exit code 255
cannot build derivation '/nix/store/1466d065nccyiacrwlrrh0hg2zib5an3-linux-5.4.1.drv': 1 dependencies couldn't be built
```
