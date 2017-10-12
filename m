From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't overrideDerivation on systemd
Date: Thu, 12 Oct 2017 22:38:58 +0000
Message-ID: <30353.c336297772@nixpkgs.nixlore.dev>
In-Reply-To: <30353@nixpkgs.nixlore.dev>
References: <30353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30353#issuecomment-336297772
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in `all-packages.nix`:
````
11945   systemd = callPackage ../os-specific/linux/systemd {
11946     utillinux = utillinuxMinimal; # break the cyclic dependency
11947     gperf = gperf_3_0; # fix build until v233
11948   }
11949     // {
11950       udev.bin = systemd;     # ${systemd.udev.bin}/bin/udevadm
11951       udev.lib = libudev.out; # ${systemd.udev.lib}/lib/libudev.*
11952     };
````

The `// {` etc. part needs to be moved inside of `systemd/default.nix` in order to keep overrideDerivation / overrideAttrs working.
