From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Fri, 14 Jun 2019 20:24:20 +0000
Message-ID: <63104.c502251197@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-502251197
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the paths in those config files are quite aware of difference between the includedir and libdir as seen in "result-dev/lib/cmake/boost_atomic-1.70.0/boost_atomic-config.cmake":
```
get_filename_component(_BOOST_CMAKEDIR "${CMAKE_CURRENT_LIST_DIR}/../" ABSOLUTE)
get_filename_component(_BOOST_INCLUDEDIR "${_BOOST_CMAKEDIR}/../../../qk9apiwla9pzawjmnc4s5qsndyhkbqdg-boost-1.70.0-dev/include/" ABSOLUTE)
get_filename_component(_BOOST_LIBDIR "${_BOOST_CMAKEDIR}/../" ABSOLUTE)
```
The issue seems to be caused by the fact that these relative paths assume that the cmake configs will be installed in libdir which points to $out/lib, but in our case they end up in "$dev/lib".
