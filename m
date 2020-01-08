From: "stolyaroleh" <stolyaroleh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Wed, 08 Jan 2020 16:19:41 +0000
Message-ID: <73940.c572144348@nixpkgs.nixlore.dev>
In-Reply-To: <73940@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#issuecomment-572144348
X-GitHub-Login: stolyaroleh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above only fixes header only libraries for Boost 1.70 and above, since headers and CMake config are in the same output.
Here's how Boost CMake config tries to find headers:
```
get_filename_component(_BOOST_INCLUDEDIR "${_BOOST_CMAKEDIR}/../../../77ia59yvf36lg8c3vz628flsmzplr817-boost-1.70.0-dev/include/" ABSOLUTE)
```
...and here's how it tries to find libraries:
```
get_filename_component(_BOOST_LIBDIR "${_BOOST_CMAKEDIR}/../" ABSOLUTE)
```
It assumes that libraries are also in `dev` output.
We need to replace above with `set(_BOOST_LIBDIR "$out/lib")` to make multiple outputs work (or submit a pull request upstream).

Edit: I just realized I can only reproduce it with a static build using clang:
```
boost170 = boost170.override {
  enableStatic = true;
  enableShared = false;
};
```
