From: "smasher164" <smasher164@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Sat, 12 Mar 2022 17:24:42 +0000
Message-ID: <24215.c1065924731@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-1065924731
X-GitHub-Login: smasher164
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that my source of breakage here was that my cmake file was checking if the CMAKE_INSTALL_PREFIX was set to the default before overriding it. However, since nix sets its own CMAKE_INSTALL_PREFIX, this branch never got triggered. I ended up just removing the `if`, but I wonder if there's a better way to deal with this.
```
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
  set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
endif()
```
