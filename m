From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cairomm library has the wrong include paths
Date: Sun, 26 Nov 2017 16:28:52 +0000
Message-ID: <32079.c347020691@nixpkgs.nixlore.dev>
In-Reply-To: <32079@nixpkgs.nixlore.dev>
References: <32079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32079#issuecomment-347020691
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is wrong:
````
#include <cairomm-1.0/cairomm/cairomm.h>
````
As can be seen from https://www.cairographics.org/documentation/cairomm/reference/image-surface_8cc-example.html, that should be just:
````
#include <cairomm/cairomm.h>
`````
 You're supposed to use pkgconfig to get the correct include paths.
````
$ nix-shell -p gcc cairomm pkgconfig
$ g++ $(pkg-config --cflags cairomm-1.0) -c test.cpp
$ g++ $(pkg-config --libs cairomm-1.0) test.o -o test
````
