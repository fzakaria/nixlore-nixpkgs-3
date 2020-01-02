From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic: set BUILD_SHARED_LIBS=OFF for cmake
Date: Thu, 02 Jan 2020 21:16:14 +0000
Message-ID: <76659.c570352748@nixpkgs.nixlore.dev>
In-Reply-To: <76659@nixpkgs.nixlore.dev>
References: <76659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76659#issuecomment-570352748
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See @orivej comments on this:
> 
> ```
> CMake does not have BUILD_STATIC_LIBS option: its meaning is project-dependent and by default it's unset. I don't think we should disable it here.
> 
> My impression is that smaller (single library) projects indeed depend on BUILD_SHARED_LIBS to select between static and shared build, as the new variable dontDisableStatic implies, but the effect of BUILD_SHARED_LIBS on larger projects is completely different.
> ```
> 
> from [#56391 (comment)](https://github.com/NixOS/nixpkgs/pull/56391#discussion_r264198732)
> 
> It may still be okay to just enable it in the static overlay though. The above PR was doing this for everything.

Yes, I was considering doing that. I've also seen other other custom options like `BUILD_STATIC_AND_SHARED`, `BUILD_BOTH_STATIC_SHARED_LIBS` and `BUILD_STATIC`, `BUILD_LIB_STATIC`. But it seems like the majority of custom options use an explicit prefix (like `foobar_BUILD_SHARED`), so those will need to be addressed individually anyway.
