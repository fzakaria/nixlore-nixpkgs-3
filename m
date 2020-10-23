From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Android tools from source (adb, SDK, Android Studio, etc.)
Date: Fri, 23 Oct 2020 07:04:07 +0000
Message-ID: <75603.c715022405@nixpkgs.nixlore.dev>
In-Reply-To: <75603@nixpkgs.nixlore.dev>
References: <75603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75603#issuecomment-715022405
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> Instead of building the entire SDK, I also looked into building only `adb` and `fastboot` here:
> https://github.com/danielfullmer/robotnix/blob/master/sdk/adb.nix
> This is much faster, but unfortunately still requires checking out the entire AOSP source. I spent a little time trying to exclude various subprojects, but `soong` (android's new build system) would complain about missing references.
> 
> As far as inclusion in nixpkgs: I think an alternative package for adb/fastboot which doesn't require accepting the SDK license would be most valuable for users. However, I'm not sure such a package would be accepted into nixpkgs if it requires checking out all of AOSP.

Maybe somebody with more knowledge of the hydra build servers / infra can tell if that would be a problem.

But is `soong` actually insisting on unneeded references, or are all of those *really* needed?
Maybe you could trace the build process and just track all files read during building, then set up a git repository with just these files in it? If it works well, this could be a fully automated process.
