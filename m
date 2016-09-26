From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo still generate wrong cmake file
Date: Mon, 26 Sep 2016 16:29:37 +0000
Message-ID: <18978.c249622196@nixpkgs.nixlore.dev>
In-Reply-To: <18978@nixpkgs.nixlore.dev>
References: <18978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18978#issuecomment-249622196
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looking at the [source](https://bitbucket.org/osrf/gazebo/src/73fae73d688a67241403ed58636f5da0fd72e314/cmake/gazebo-config.cmake.in?at=default&fileviewer=file-view-default):
    set(@PKG_NAME@_PLUGIN_PATH "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@/gazebo-@GAZEBO_MAJOR_VERSION@/plugins") 

It seems that `CMAKE_INSTALL_LIBDIR` should be relative to `CMAKE_INSTALL_PREFIX`
