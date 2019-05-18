From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-generate-config` multi-device file systems: only one luks device entry generated
Date: Sat, 18 May 2019 13:58:21 +0000
Message-ID: <44917.c493679181@nixpkgs.nixlore.dev>
In-Reply-To: <44917@nixpkgs.nixlore.dev>
References: <44917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44917#issuecomment-493679181
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Spass1966 my working config back when I still used such a setup (Btrfs as a "single" fs over 2 LUKS volumes):

```nix
boot.initrd.luks = 
 { devices =
   { "systemA".device = "/dev/disk/by-uuid/1d57fb8c-301b-4d8c-8652-dcda39910404";
     "systemB".device = "/dev/disk/by-uuid/d68d217b-5443-49ca-af1b-9f2eacb73d8b";
     "cryptswap".device = "/dev/disk/by-uuid/472d5c58-d834-4ff8-82f1-f98d627e9163";
   };
   reusePassphrases = true;
};
fileSystems."/" =
{ device = "/dev/disk/by-uuid/0cd6d909-dba3-4542-a3b3-bffa16f6ce78";
  fsType = "btrfs";
  options = [ "subvol=nixos_root" ];
};
```

You have to change the "systemA" and "systemB" to the names of your LUKS volumes and also change the device UUIDs.
