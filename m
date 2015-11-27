From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Fri, 27 Nov 2015 13:30:06 +0000
Message-ID: <11276.c160140078@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160140078
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbakke hmm, good question. We may not even need to apply the patch. For example, it might even be easier just to generate:

```
{ config, pkgs, ... }:

{
    # We have detected an SSD with NCQ TRIM blacklisted. 
    boot.kernelParams = [ "libata.force=noncq" ];
}
```
