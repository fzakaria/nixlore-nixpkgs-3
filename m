From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom black video on NixOS
Date: Tue, 29 May 2018 16:55:05 +0000
Message-ID: <41203.c392851780@nixpkgs.nixlore.dev>
In-Reply-To: <41203@nixpkgs.nixlore.dev>
References: <41203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41203#issuecomment-392851780
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured out, this is due to kernel upgrade 4.15 -> 4.16 (I'm on `linux_latest`)
```
boot.kernelPackages = pkgs.linuxPackages_4_14;
```
fixes that.
