From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Black screen with amdgpu
Date: Mon, 04 Feb 2019 03:44:30 +0000
Message-ID: <54050.c460123254@nixpkgs.nixlore.dev>
In-Reply-To: <54050@nixpkgs.nixlore.dev>
References: <54050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54050#issuecomment-460123254
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My /boot just filled up in my latest attempt to check the state of master, which prompted me to have to clean out old profiles. That motivated me to bother to track the nixpkgs github repo for my kernels so I could make myself a fallback of a known-working kernel (4.19.5). Since I went to the trouble to do that, I also tried the latest 4.20 kernel from nixpkgs unstable (currently at 4.20.5, since 4.20.6 hasn't made it to the channel yet).

Long story short: it works! So perhaps time will fix the issue for you too and perhaps kernel 4.20 should be brought into the 18.09 branch of nixpkgs.

I suspect that one of the many powerplay fixes that AMD brought in for 4.20 fixed things but I'm not willing to do the deep analysis needed to confirm. Overall, my experience is that AMD support in the kernel (cpu, gpu, chipset) has been pretty buggy for me!

edit: In case it helps, here is what I put in my nixos config file:
```
  boot.kernelPackages = (
    import (
        builtins.fetchGit {
          name = "nixpkgs-working-gpu";
          url = "https://github.com/NixOS/nixpkgs.git";
          ref = "master";
          rev = "a79f0a4fa0cd7eea42edc30307a624af59c3ba31";
      }
    ) {}
  ).linuxPackages_latest;
```
