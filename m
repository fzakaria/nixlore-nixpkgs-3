From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk8: swtich darwin to adoptopenjdk8 at jdk8u212-b04
Date: Sun, 23 Jun 2019 14:25:22 +0000
Message-ID: <63667.c504757022@nixpkgs.nixlore.dev>
In-Reply-To: <63667@nixpkgs.nixlore.dev>
References: <63667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63667#issuecomment-504757022
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of `adoptopenjdk-openj9-bin-8` fails for me on macos 10.13:

```
building '/nix/store/56a2zn6v30vyknpp4f6afnrv921309dn-OpenJDK8U-jdk_x64_mac_openj9_8u212b04_openj9-0.14.2.tar.gz.drv'...

trying https://github.com/AdoptOpenJDK/openjdk8-binaries/releases/download/jdk8u212-b04_openj9-0.14.2/OpenJDK8U-jdk_x64_mac_openj9_8u212b04_openj9-0.14.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   649    0   649    0     0   1690      0 --:--:-- --:--:-- --:--:--  1694
100  108M  100  108M    0     0   582k      0  0:03:10  0:03:10 --:--:-- 1161k
building '/nix/store/pfh4bljwpjq08wiy7cc90db04wsw9mmz-adoptopenjdk-openj9-bin-8.0.212.drv'...
unpacking sources
unpacking source archive /nix/store/6hjjbvw9lyh8b8s6vbk82q94nds03ywf-OpenJDK8U-jdk_x64_mac_openj9_8u212b04_openj9-0.14.2.tar.gz
source root is jdk8u212-b04
setting SOURCE_DATE_EPOCH to timestamp 1558507151 of file jdk8u212-b04/Contents/Home/jre/lib/server/libjvm.dylib
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
ln: failed to create symbolic link '/nix/store/1dicsm5jvgwsvjyw6j337ldhckkgnwzp-adoptopenjdk-openj9-bin-8.0.212/jre': File exists
builder for '/nix/store/pfh4bljwpjq08wiy7cc90db04wsw9mmz-adoptopenjdk-openj9-bin-8.0.212.drv' failed with exit code 1
```
