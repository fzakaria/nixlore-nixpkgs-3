From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Fri, 27 Mar 2020 13:32:14 +0000
Message-ID: <83492.c605002658@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-605002658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, with 4.19 it builds for me, so for now you can configure
```nix
{ # in configuration.nix
  boot.kernelPackages = pkgs.linuxPackages_4_19;
}
```
