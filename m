From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Sun, 11 Sep 2016 21:10:16 +0000
Message-ID: <18386.c246204858@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-246204858
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda Are you talking about cross-compiling using a version of GCC other than 5?  I think that would probably work.  You would have to change the logic in `all-packages.nix` for `gccCrossStageStatic` and `gccCrossStageFinal`.  I don't think my pull request makes that easier or harder.  Previously we just hard-coded the policy that the cross system uses the same GCC as the native system.  Now, in this pull request, I am hard-coding the policy that the cross system uses GCC 5.  I just did that because it was convenient, but we'll probably update that whenever we update the gcc used for the native system, which is currently hard-coded to be gcc5 (`gcc = gcc5;` in `all-packages.nix`).

I imagine you might be able to make it easier to override the cross GCC by having an attribute like this `all-packages.nix` that you override, but I am not sure:

```
crossGccExpressionFile = ../development/compilers/gcc/5;
```

I'm not interested in adding that feature in this pull request; it can be added later.
