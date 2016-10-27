From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.12.0
Date: Thu, 27 Oct 2016 16:54:37 +0000
Message-ID: <19903.c256704543@nixpkgs.nixlore.dev>
In-Reply-To: <19903@nixpkgs.nixlore.dev>
References: <19903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19903#issuecomment-256704543
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you actually run this? The probe loader binary won't work for me

```
▶ sudo ./result/bin/sysdig-probe-loader 
./result/bin/sysdig-probe-loader: line 42: sysdig: command not found
* Unloading sysdig-probe, if present
rmmod: ERROR: Module sysdig_probe is not currently loaded
* Running dkms autoinstall
./result/bin/sysdig-probe-loader: line 63: dkms: command not found
* Trying to load a system sysdig-probe, if present
* Trying to load a dkms sysdig-probe, if present
* Trying to find precompiled sysdig-probe for 4.8.4
Found kernel config at /proc/config.gz
* Trying to download precompiled module from https://s3.amazonaws.com/download.draios.com/stable/sysdig-probe-binaries/sysdig-probe--x86_64-4.8.4-cca4c53e330f101c0fa3e5733360619d.ko
Download failed, consider compiling your own sysdig-probe and loading it or getting in touch with the sysdig community
```

And without it, the sysdig binary will not run
