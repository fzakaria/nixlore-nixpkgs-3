From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 18:13:46 +0000
Message-ID: <18978.c249651078@nixpkgs.nixlore.dev>
In-Reply-To: <18978@nixpkgs.nixlore.dev>
References: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978#issuecomment-249651078
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only take make a good guess:

``` nix
cmakeFlags=["-DCMAKE_INSTALL_LIBDIR=lib"];
```

also enable withQuickBuild to skip the tests.

The strange thing, is that all the files actually end up in the correct directory.

you could try to add and add a test command:

``` nix
preBuild = ''
cmake ${cmakeDir:-.} $cmakeFlags "${cmakeFlagsArray[@]}"
exit 1
'';
```

and build with "-K" flag to keep the build directory. Then you could run make from the build directory
to see if the generated cmake file includes the right paths. Maybe cmake also generates a target just for cmake files, so you do not have to compile everything to see if this works.

otherwise just patch this file: https://bitbucket.org/osrf/gazebo/src/73fae73d688a67241403ed58636f5da0fd72e314/cmake/gazebo-config.cmake.in?at=default&fileviewer=file-view-default
