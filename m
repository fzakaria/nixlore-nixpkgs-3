From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Sat, 26 Jun 2021 01:46:33 +0000
Message-ID: <63104.c868924895@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-868924895
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I don't believe this is fixed yet— I'm still seeing the issue on the boost171 in the 21.05 release:

```
$ grep filename /nix/store/y2pf8fd3a2vmggq13msjp04mn0wxjc0s-boost-1.71.0-dev/lib/cmake/boost_system-1.71.0/boost_system-config.cmake
get_filename_component(_BOOST_CMAKEDIR "${CMAKE_CURRENT_LIST_DIR}/../" ABSOLUTE)
get_filename_component(_BOOST_REAL_CMAKEDIR "${CMAKE_CURRENT_LIST_DIR}/../" ABSOLUTE)
get_filename_component(_BOOST_INCLUDEDIR "${_BOOST_CMAKEDIR}/../../../y2pf8fd3a2vmggq13msjp04mn0wxjc0s-boost-1.71.0-dev/include/" ABSOLUTE)
get_filename_component(_BOOST_LIBDIR "${_BOOST_CMAKEDIR}/../" ABSOLUTE)
  get_filename_component(_BOOST_CMAKEDIR "${CMAKE_CURRENT_LIST_DIR}/../" ABSOLUTE)
```
