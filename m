From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init at 4.0
Date: Mon, 30 May 2016 15:55:14 +0000
Message-ID: <15664.c222519531@nixpkgs.nixlore.dev>
In-Reply-To: <15664@nixpkgs.nixlore.dev>
References: <15664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15664#issuecomment-222519531
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an additional dependency on the `cudatoolkit` package.
 Once everything is unpacked and installed, the file `$out/include/cudnn.h:63` contains:

``` c
 #include "driver_types.h"
```

 It makes sense to add `${cudatoolkit}/include` to the propagated inputs:

``` nix
{
   propagatedBuildInputs = [ cudatoolkit ];
}
```
