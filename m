From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Mon, 09 Apr 2018 02:44:24 +0000
Message-ID: <27934.c379612483@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-379612483
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer The special substituter stuff is only necessary to use a native cache for cross builds.
 - Cross compilation from macOS with GCC should already work (https://github.com/input-output-hk/nix-hs-hello-windows/tree/build-more).
 - Cross compilation with LLVM is tracked in https://github.com/NixOS/nixpkgs/issues/36867.
 - macOS->iOS cross compilation with prebuilt libraries via the SDK's tbd files I am working on now.
   - adaa110a72175c4f841722ab7d2bee7564656e91 is quite useful to avoid infinite recursion, but is unfortunately currently stuck on staging.
