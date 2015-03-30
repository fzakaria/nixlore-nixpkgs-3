From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Mon, 30 Mar 2015 21:36:48 +0000
Message-ID: <6821.c87838990@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87838990
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is modifying the dylibs after the fact, which may or may not be easier than trying to coax build-tools (like CMake) into doing "the right thing". A couple useful tips:
- [`install_name_tool`](http://www.unix.com/man-page/osx/1/install_name_tool/) can be used to change the id/rpaths of a dylib
- Passing `-headerpad_max_install_names` to the linker will leave some extra padding so that `install_name_tool` has enough room to add/replace the paths

It might be useful to always set `NIX_LDFLAGS=-headerpad_max_install_names` in Darwin's stdenv: I can't imagine it would do any harm.
