From: "InfiniteCoder01" <InfiniteCoder01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake builds can't find `pthread.h`
Date: Wed, 05 Jun 2024 11:32:44 +0000
Message-ID: <74303.c2149605394@nixpkgs.nixlore.dev>
In-Reply-To: <74303@nixpkgs.nixlore.dev>
References: <74303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74303#issuecomment-2149605394
X-GitHub-Login: InfiniteCoder01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it by adding this to CMakeLists.txt as in https://stackoverflow.com/questions/54587052/cmake-on-mac-could-not-find-threads-missing-threads-found (yeah, it's for mac, but nix seems to have the same issue):
```CMake
find_program(NIXOS "nixos-version")
if(NIXOS)
  set(CMAKE_THREAD_LIBS_INIT "-lpthread")
  set(CMAKE_HAVE_THREADS_LIBRARY 1)
  set(CMAKE_USE_WIN32_THREADS_INIT 0)
  set(CMAKE_USE_PTHREADS_INIT 1)
  set(THREADS_PREFER_PTHREAD_FLAG ON)
endif()
```
