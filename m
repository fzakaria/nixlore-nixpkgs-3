From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 21 Apr 2018 16:05:57 +0000
Message-ID: <39295.c383309088@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-383309088
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the build fails with the following errors:

```
CMake Error at /nix/store/pw831glmj7p4n8kkdvrcbmfxks5gwndp-cmake-3.10.2/share/cmake-3.10/Modules/FindBoost.cmake:1928 (message):
  Unable to find the requested Boost libraries.

  Boost version: 1.66.0

  Boost include path:
  /nix/store/v6h7zmbxpblcl8k6pmn4kwiv7q7nq469-boost-1.66_0-dev/include

  Could not find the following static Boost libraries:

          boost_date_time
          boost_filesystem
          boost_log
          boost_log_setup
          boost_thread
          boost_program_options
          boost_regex
          boost_atomic

  Some (but not all) of the required Boost libraries were found.  You may
  need to install these additional Boost libraries.  Alternatively, set
  BOOST_LIBRARYDIR to the directory containing Boost libraries or BOOST_ROOT
  to the location of Boost.
Call Stack (most recent call first):
  CMakeLists.txt:129 (find_package)


-- Found PythonInterp: /nix/store/sz9x7gpmlpk05q952b9vq87hbgn26hkc-python-2.7.14/bin/python (found version "2.7.14")
CMake Warning (dev) in miniupnp/miniupnpc/CMakeLists.txt:
  A logical block opening on the line

    /build/source/miniupnp/miniupnpc/CMakeLists.txt:51 (if)

  closes on the line

    /build/source/miniupnp/miniupnpc/CMakeLists.txt:53 (endif)

  with mis-matching arguments.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Error at CMakeLists.txt:357 (qt5_add_resources):
  Unknown CMake command "qt5_add_resources".


-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/g23g9w90mxfc7hzf25h8crrbavmg5rym-nano-wallet-12.1.drv' failed with exit code 1
error: build of '/nix/store/g23g9w90mxfc7hzf25h8crrbavmg5rym-nano-wallet-12.1.drv' failed
```


I updated cmake to 3.11.1 but still got the same error.
