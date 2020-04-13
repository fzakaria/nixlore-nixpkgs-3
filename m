From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Mon, 13 Apr 2020 02:37:01 +0000
Message-ID: <53901.c612722455@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-612722455
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I had some free time this weekend and decided to take a stab at making a test for this. It can be found at this [secure-boot-wip](https://github.com/danielfullmer/nixpkgs/tree/secure-boot-wip) branch.
See this for an nicer visualization of the commits: https://github.com/NixOS/nixpkgs/compare/master...danielfullmer:secure-boot-wip

To easily test:
```
nix-build "https://github.com/danielfullmer/nixpkgs/archive/secure-boot-wip.tar.gz" -A nixosTests.systemd-boot.secureBoot
```

It uses [ovmf-vars-generator](https://github.com/rhuefi/qemu-ovmf-secureboot) to load a certificate into `nvram` and enable secure boot. It still definitely needs some reorganization, but I'm out of time today and I finally got it working--so I thought I might share. :)
