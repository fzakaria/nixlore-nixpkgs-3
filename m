From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Android Studio improvements
Date: Thu, 02 Aug 2018 14:38:26 +0000
Message-ID: <44310.c409949767@nixpkgs.nixlore.dev>
In-Reply-To: <44310@nixpkgs.nixlore.dev>
References: <44310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44310#issuecomment-409949767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were apparently two problems at that point.  ATM reverting your commit fixed the tarball job for me, so I pushed that.  Maybe this is doable by fixing the tarball job instead, but at least for now...

EDIT: log, as Hydra's are badly shown now:
```
running tests
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
checking Nixpkgs on i686-linux
trace: android-studio-preview and androidStudioPackages.preview are old aliases
and will be dropped at some point, please use androidStudioPackages.beta
instead (corresponds to the correct channel name).
Nixpkgs on i686-linux evaluated with warnings, aborting
build time elapsed:  0m0.087s 0m0.097s 0m32.663s 0m1.847s
builder for '/nix/store/bq6mlis3yqda1i4i98palhiml5zi6rzk-nixpkgs-tarball-18.09pre1234.abcdef.drv' failed with exit code 1
```
