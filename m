From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cairomm library has the wrong include paths
Date: Sun, 26 Nov 2017 16:08:22 +0000
Message-ID: <32079.c347019211@nixpkgs.nixlore.dev>
In-Reply-To: <32079@nixpkgs.nixlore.dev>
References: <32079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32079#issuecomment-347019211
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a little illustration, this fails to compile:
```
nix-shell -p cairomm -p cairo -p gcc
g++ main.c
```
```
#include <cairomm-1.0/cairomm/cairomm.h>
#include <stdio.h>

int main()
{
    printf("Hello World");
    return 0;
}
```
```
In file included from main.c:1:0:
/nix/store/iv4n9f1lmq1is9v4bdh08g5aa94qj05a-cairomm-1.12.0-dev/include/cairomm-1.0/cairomm/cairomm.h:34:27: fatal error: cairommconfig.h: No such file or directory
 #include <cairommconfig.h>
                           ^
compilation terminated.
```
... And cairommconfig.h isn't even in the cairomm package?
