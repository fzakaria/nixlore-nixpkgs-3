From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Mon, 30 Mar 2015 22:11:23 +0000
Message-ID: <6821.c87852185@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87852185
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@henrytill @shlevy Does CMake even support such a scenario (aside from manually moving the dylibs over)? If it doesn't, then #6947 might still be a good default, since you'd still have to manually `mv` the files over.

Note: I'm referring specifically to installing to more than one prefix with a single `cmake` invocation. If it's just a matter of pointing cmake at `$otherPrefix` instead of `$out`, #6947 could still work well if the `DCMAKE_INSTALL_NAME_DIR` flag is opt-out.
