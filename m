From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Fri, 08 Jun 2018 16:54:45 +0000
Message-ID: <41703.c395821752@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-395821752
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The simulator is using virtualization if your image cpu architecture matches the one on your host (i.e. x86_64). Adding a package probably does not help here.
You should be able to see a kvm device on your machine: 

```
ls -la /dev/kvm
crw-rw-rw- 10,232 root  6 Jun 10:44 /dev/kvm
```

Also enable depending on your cpu vendor the corresponding kernel module in configuration.nix:

```
boot.kernelModules = ["kvm-intel"];
```
