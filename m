From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower segfaults on 20.03 unless service is enabled
Date: Sat, 14 Mar 2020 19:51:23 +0000
Message-ID: <82529.c599127628@nixpkgs.nixlore.dev>
In-Reply-To: <82529@nixpkgs.nixlore.dev>
References: <82529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82529#issuecomment-599127628
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it will be of much use without debugging symbols.  For example:
```bash
nix-build -E 'with (import <nixpkgs> {}); upower.overrideAttrs (a_: { dontStrip = true; })' -Q
```
