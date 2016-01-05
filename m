From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Tue, 05 Jan 2016 15:34:29 +0000
Message-ID: <11740.c169036276@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169036276
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/HASHPATH/ati-drivers-15.7/lib/fglrx/switchlibglx

```
Usage:
switchlibglx   amd|intel|query
amd:   switches to the AMD version of libglx.so .
intel: switches to the open-source version of libglx.so .
```

FTW we should delete or adapt the scripts in that directory because they won't work as is in nixos.
glxinfo is for when using the open-source version of libglx.so.
fglrxinfo is for when using the AMD version of libglx.so.
The nixos package definitely does not use the open-source version of libglx.so by default.
In order to fix glxinfo to work as OP expects, the open-source version of libglx.so needs to be re-built or patched to look at the correct paths if ati-drivers is installed.
As we don't use the open-source version of libglx.so in ati-drivers - glxinfo failing is a non-issue unless the option to use the open-source version of libglx.so is added to ati-drivers.

What this report did expose is that in ati-drivers there are missing library paths to libstdc++.so.6 and that there is also an empty entry pointing to libX11.so.6.
Fixing those two issue likely solves any other issues people (like me) were having with ati-drivers.
