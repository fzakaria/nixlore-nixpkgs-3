From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 14:09:29 +0000
Message-ID: <18978.c249579976@nixpkgs.nixlore.dev>
In-Reply-To: <18978@nixpkgs.nixlore.dev>
References: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978#issuecomment-249579976
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 yes, sorry for the extremely bad bug report. I'm in a hurry and recompiling gazebo takes hours.

This is one a dependency I have in the nix shell I need to run: [default.nix](https://gist.github.com/nico202/90f832713e07ea3fba5bc35dcb1e2eee)

It is failing to find gazebo. This is the error I get:

```
-- Found Protobuf: /nix/store/5s149wk0b1yqkas54r53yzq4lqd5d13v-protobuf-2.6.1-lib/lib/libprotobuf.so;-lpthread (found version "2.6.1") 
CMake Error at /nix/store/i3a69xr2irahb3ykkwrvfxkza6y7an6h-gazebo-6.5.1/lib/cmake/gazebo/gazebo-config.cmake:95 (message):
  Library 'gazebo' in package GAZEBO is not installed properly
Call Stack (most recent call first):
  CMakeLists.txt:14 (find_package)
```

(different gazebo version (6.5/7) because I'm trying both)
