From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Tue, 31 May 2022 02:11:02 +0000
Message-ID: <72970.c1141596233@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1141596233
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR (#175548) that fixes the `mount.bcachefs.sh` script which should allow you to mount using the UUID instead of the devices themselves. I am able to now mount a non-root filesystem by setting `fsType = "bcachefs.sh"` like so:

```nix
"/data" = {
  device = "64adc9ee-d89d-4a2c-bb4d-6e22a7ab5219";
  fsType = "bcachefs.sh";
  options = [ "verbose" "nofail" "noatime" "x-systemd.device-timeout=10s" ];
};
```
