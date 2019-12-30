From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackagesFor: wireguard: respect supported kernel versions
Date: Mon, 30 Dec 2019 23:32:04 +0000
Message-ID: <76722.c569826689@nixpkgs.nixlore.dev>
In-Reply-To: <76722@nixpkgs.nixlore.dev>
References: <76722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76722#issuecomment-569826689
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In all-packages.nix, you can see ```
  linuxPackages_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_4);
  linuxPackages_4_9 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_9);
```
Reason why attrset packages are evaluated: https://github.com/NixOS/nixpkgs/pull/58207
