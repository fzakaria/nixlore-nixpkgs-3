From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Option `virtualisation.qemu.program' has no description
Date: Sun, 23 Jun 2019 17:15:03 +0000
Message-ID: <63299.c504770445@nixpkgs.nixlore.dev>
In-Reply-To: <63299@nixpkgs.nixlore.dev>
References: <63299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63299#issuecomment-504770445
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  # This option is a dummy that if used in conjunction with
  # modules/virtualisation/qemu-vm.nix gets merged with the same option defined
  # there and only is declared here because some modules use
  # test-instrumentation.nix but not qemu-vm.nix.
  #
  # One particular example are the boot tests where we want instrumentation
  # within the images but not other stuff like setting up 9p filesystems.
  options.virtualisation.qemu.program = mkOption { type = types.path; };
```
This must be the source of the warning:  the original option has been removed (aad5d1f9a7b933442c646f1f1d69b5d9df0ffbcf) so now only the dummy option is left and has no description. I don't see any other occurance of `qemu.program` so I guess it's safe to remove.
