From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No in-build execution for CMake managed builds
Date: Mon, 24 Feb 2020 17:15:45 +0000
Message-ID: <22060.c590445078@nixpkgs.nixlore.dev>
In-Reply-To: <22060@nixpkgs.nixlore.dev>
References: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060#issuecomment-590445078
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dug in the nixpkgs tree and found that some packages actually set -DCMAKE_SKIP_BUILD_RPATH=OFF, to reverse the effect of the setup hook and be able to run binaries from the build tree.
> 
> Digging a bit more I found that -DCMAKE_SKIP_BUILD_RPATH=ON was added in 2009. Commit [f3c2348](https://github.com/NixOS/nixpkgs/commit/f3c23487a2c8a09b7f77bf32e2c1ef7a7276414b) added it to the cmake setup hook after it having been manually set in a few packages earlier that year.
> 
> In 2016 an attempt was made to change from -DCMAKE_SKIP_BUILD_RPATH=ON to -DCMAKE_BUILD_WITH_INSTALL_RPATH=TRUE, but it was reverted due to a blocking darwin issue: [d5d4606](https://github.com/NixOS/nixpkgs/commit/d5d4606190fc951b421e2bbd47585b99c46bf6bf). I'm not sure that commit would have fixed _this_ issue, but the discussion that lead up the the revert is worth a read:#15881.
> 
> After that revert, -DCMAKE_SKIP_BUILD_RPATH=OFF popped up in various package to workaround this issue.
> 
> I wonder if we could try removing it again, possibly only for Linux?

I'd highly appreciate that. I've had the same issue too. 😀
