From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5.qtbase` build failure on darwin
Date: Fri, 12 May 2017 11:40:12 +0000
Message-ID: <25723.c301054741@nixpkgs.nixlore.dev>
In-Reply-To: <25723@nixpkgs.nixlore.dev>
References: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723#issuecomment-301054741
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i suppose this cmath error is triggered by the compiler switch -std=c++11 in the mkspecs of qmake/qt for the mac plattform. We heavily sed the files in qtbase/default.nix L103-105. From there on you can play with the include path ordering of libc++ and c-std-headers.
