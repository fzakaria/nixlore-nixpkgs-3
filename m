From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot load kvm_intel inside a VM (nested virtualisation)
Date: Fri, 11 Aug 2017 19:19:41 +0000
Message-ID: <27930.c321897367@nixpkgs.nixlore.dev>
In-Reply-To: <27930@nixpkgs.nixlore.dev>
References: <27930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27930#issuecomment-321897367
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS tests set `-cpu kvm64` for reproducibility which disables nested kvm.

To enable for yourself make sure that the module is loaded with `nested=1` on the host:
```
# modprobe -r kvm_intel
# modprobe kvm_intel nested=1
```
To persist:
```
boot.extraModprobeConfig = "options kvm_intel nested=1"
```

Make sure your VM is started with `-cpu host` and `-enable-kvm`.

You can test if the VM has support for nested kvm by running:
```
grep vmx /proc/cpuinfo
```
