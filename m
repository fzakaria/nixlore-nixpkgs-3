From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc48_multi doesn't build
Date: Tue, 07 Jan 2014 22:22:53 +0000
Message-ID: <1472.c31786352@nixpkgs.nixlore.dev>
In-Reply-To: <1472@nixpkgs.nixlore.dev>
References: <1472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1472#issuecomment-31786352
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/vcunat/nixpkgs/commit/60e068b87d584a50a176e3281fbef2bc6da987b2 it builds, but virtualbox itself fails to build

```
Checking for static stc++ library: 
  libstdc++ not found at libstdc++.a or libstdc++ headers not found
  Check the file /tmp/nix-build-virtualbox-4.2.18-3.10.25.drv-0/VirtualBox-4.2.18/configure.log for detailed error information.
```

libstdc++.a is not present in fact in that gcc (I don't know why it wants a static version).
