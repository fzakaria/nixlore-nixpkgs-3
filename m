From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade digikam: 6.2.0 -> 6.4.0
Date: Sat, 08 Aug 2020 21:15:45 +0000
Message-ID: <77581.c670974605@nixpkgs.nixlore.dev>
In-Reply-To: <77581@nixpkgs.nixlore.dev>
References: <77581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-670974605
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking out loud: I'm similarly interested in updating digiKam. I've tried building 7.0.0 and also ran into issues with cmake and exiv2:
> 
> ```
> CMake Error at /nix/store/svp61b8162v6vfh4gk5a4bmxz4nbvy1z-exiv2-0.27.2-dev/lib/cmake/exiv2/exiv2Config.cmake:85 (message):
>   The imported target "exiv2-xmp" references the file
> 
>      "/nix/store/svp61b8162v6vfh4gk5a4bmxz4nbvy1z-exiv2-0.27.2-dev/lib/libexiv2-xmp.a"
> 
>   but this file does not exist.
> ```
> 
> So it looks like it's looking for `/lib/libexiv2-xmp.a` inside `${exiv2.dev}`, but that file is actually present in the default `out` target, not the `dev` one. Not entirely sure how to resolve, but I'll poke at bit by bit over the coming days.

Thanks for taking a look at this! I initially found this and totally forgot to post... 

Everything seems to be present but the `buildPhase` acts like it can’t find anything. 

As far as I know, files in either `out` or `dev` should be fine, so I’m not sure what is going on with this one.
 
Interested to know if you or anybody else finds anything on this, though.
