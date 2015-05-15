From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Add isPc helper to replace (isi686 || isx86_64)
Date: Fri, 15 May 2015 22:41:30 +0000
Message-ID: <7846.c102541701@nixpkgs.nixlore.dev>
In-Reply-To: <7846@nixpkgs.nixlore.dev>
References: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846#issuecomment-102541701
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An idea I had for simplify things would be use something like:

```
isX86    # All x86 variations
isX86_32 # x86 32bit (i{3,4,5,6,7}86)
isX86_64 # x86 64bit (amd64)
isARM    # All ARM variations
isARM_32 # ARM 32bit (armv{5,6,7,8,+})
isARM_64 # ARM 64bit (armv{8,+})
...
isMIPS
isMIPS_32
isMIPS_64
isPPC
isPPC_32
isPPC_64
isSPARC
isSPARC_32
isSPARC_64
```

This would use a generic base identifier (`X86`) and then add on `_32` & `_64` for specifying Bits.  `x86_32` would be less politically correct than using `i686`, but might help to avoid confusion.  Obviously some of these listed are not necessary since Nix doesn't support some of the listed arch's or variations there of.
