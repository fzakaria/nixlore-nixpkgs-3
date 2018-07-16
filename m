From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Set a sensible strict action environment.
Date: Mon, 16 Jul 2018 12:08:34 +0000
Message-ID: <43530.c405226806@nixpkgs.nixlore.dev>
In-Reply-To: <43530@nixpkgs.nixlore.dev>
References: <43530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43530#issuecomment-405226806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43530&attempt_id=d8247f73-9bfb-4d3c-8dc9-cbd9a9b1e9a3)

Attempted: bazel

Partial log (click to expand)
```
src/main/cpp/blaze_util_posix.cc: In function 'uint64_t blaze::AcquireLock(const string&, bool, bool, blaze::BlazeLock*)':
src/main/cpp/blaze_util_posix.cc:667:3: warning: ignoring return value of 'int ftruncate(int, __off_t)', declared with attribute warn_unused_result [-Wunused-result]
   (void) ftruncate(lockfd, 0);
   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
src/main/cpp/blaze_util_posix.cc: At global scope:
src/main/cpp/blaze_util_posix.cc:404:15: warning: 'std::__cxx11::string blaze::RunProgram(const string&, const std::vector<std::__cxx11::basic_string<char> >&)' defined but not used [-Wunused-function]
 static string RunProgram(const string& exe,
               ^~~~~~~~~~
building of ‘/nix/store/hbcq8a1nkqi509skcjdpck4di0cyn9n8-bazel-0.13.0.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/hbcq8a1nkqi509skcjdpck4di0cyn9n8-bazel-0.13.0.drv’ failed
```
