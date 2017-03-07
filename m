From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create a thin volume
Date: Tue, 07 Mar 2017 13:42:14 +0000
Message-ID: <14394.c284724113@nixpkgs.nixlore.dev>
In-Reply-To: <14394@nixpkgs.nixlore.dev>
References: <14394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14394#issuecomment-284724113
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken my boot (initrd) which included this for my rootfs to work:
```
      extraUtilsCommands = ''
        # cache_check
        copy_bin_and_libs ${pkgs.thin-provisioning-tools}/sbin/pdata_tools
      '';
```
Now LVM uses a hardcoded path to the thin-provisioning-tools and that is nuked creating the initrd.

Any idea how to fix this? I can't boot 17.03 otherwise.
