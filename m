From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-good: Add missing xfixes/xdamage dependencies
Date: Tue, 22 Jan 2019 16:46:34 +0000
Message-ID: <54463.rc249866269@nixpkgs.nixlore.dev>
In-Reply-To: <54463.rc249851557@nixpkgs.nixlore.dev>
References: <54463@nixpkgs.nixlore.dev> <54463.rc249851557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54463#discussion_r249866269
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/srt/default.nix b/pkgs/development/libraries/srt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0cv73j9c8024p6pg16c4hiryiv4jpgrfj2xhfdaprsikmkdnygmz";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ openssl ];
> +
> +  configurePhase = "cmake . -DCMAKE_INSTALL_PREFIX=$out";

> CMAKE_INSTALL_PREFIX should be added automatically by the cmake hook

@matthewbauer That doesn't work for me, without giving it explicitly, I get this build error:

```
-- Check if compiler accepts -pthread - yes
-- ADDING TRANSITIVE LINK DEP to:srt_shared : -pthread 
-- ADDING TRANSITIVE LINK DEP to:srt_static : -pthread 
-- INSTALL DIRS: bin= lib=/nix/store/vrmb9zrivwnb6519y1ysb8ni7w2j5zdl-srt-1.3.1/lib shlib=/nix/store/vrmb9zrivwnb6519y1ysb8ni7w2j5zdl-srt-1.3.1/lib include=/nix/store/vrmb9zrivwnb6519y1ysb8ni7w2j5zdl-srt-1.3.1/include
-- C++ VERSION: Setting C++11 compat flag for gnu compiler
CMake Error at CMakeLists.txt:636 (install):
  install TARGETS given no RUNTIME DESTINATION for executable target
  "srt-live-transmit".
Call Stack (most recent call first):
  CMakeLists.txt:667 (srt_add_program)
  CMakeLists.txt:690 (srt_add_application)
```
