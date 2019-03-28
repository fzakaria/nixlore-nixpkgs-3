From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage-run improvements
Date: Thu, 28 Mar 2019 20:28:44 +0000
Message-ID: <57169.c477758517@nixpkgs.nixlore.dev>
In-Reply-To: <57169@nixpkgs.nixlore.dev>
References: <57169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57169#issuecomment-477758517
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I've read around the problem, appimages assume a core of available library modules that don't need to be included with the app. Could it be that appimage-run is out of sync with that list?

Yes, that is exactly the problem this PR is supposed to solve. However `libltdl.so` (which is part of `libtool.lib` in nixpkgs) isn't on [the list](https://github.com/AppImage/pkg2appimage/blob/master/excludelist).

I'd be in favor of including it anyways, since the main purpose of `appimage-run` is convenience and if there exists one package that expects `libltdl.so`, there are probably more. What do you think @tilpner?
