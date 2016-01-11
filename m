From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Mon, 11 Jan 2016 17:25:25 +0000
Message-ID: <6390.c170625325@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-170625325
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hodapp87, `executableHaskellDepends` is not the right place to do this: that attribute is for dependencies that are written in _Haskell_. System dependencies that contain libraries should go into `executableSystemDepends` and system dependencies that contain executables should go into `executableToolDepends`.
