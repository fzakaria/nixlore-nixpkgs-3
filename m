From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot customization for DSDT patch
Date: Sat, 14 Jul 2018 02:45:05 +0000
Message-ID: <38352.c404993141@nixpkgs.nixlore.dev>
In-Reply-To: <38352@nixpkgs.nixlore.dev>
References: <38352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38352#issuecomment-404993141
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joseph-long could you elaborate a bit on how you got this working?  I've been trying to figure it out and have gotten stuck.  So far I have:

```nix
let patched_dsdt_initrd = pkgs.makeInitrd {
  compressor = "cat";
  contents = [
    { object = ./dsdt.aml;
      symlink = "kernel/firmware/acpi/dsdt.aml";
    }
  ];
}; in

{
  boot.kernelParams = [ "mem_sleep_default=deep" ];
  boot.initrd.prepend = [ "${patched_dsdt_initrd}/initrd" ];

  boot.loader.systemd-boot.enable = true;
}
```

and that doesn't seem to do the right thing, so I'm wondering what does.
