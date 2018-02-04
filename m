From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sun, 04 Feb 2018 20:48:54 +0000
Message-ID: <34526.c362938364@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362938364
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc 
The test fails on `aarch64` due to a problem with OCR; the root of the problem seems to be:
```
machine: waiting for (?^:Alice Foobar) to appear on the screen
machine: performing optical character recognition
machine: sending monitor command: screendump /build/ocrin.ppm
sh: command: not found
```
and later:
```
convert: unable to open image `/build/ocrin.ppm': No such file or directory @ error/blob.c/OpenBlob/2735.
convert: no images defined `tiff:-' @ error/convert.c/ConvertImageCommand/3258.
```
Is there a known issue with OCR on `aarch64`?
