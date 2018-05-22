From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [NOMERGE] llvm: fix cross-compilation, alternative approach
Date: Tue, 22 May 2018 22:09:19 +0000
Message-ID: <40711.c391156879@nixpkgs.nixlore.dev>
In-Reply-To: <40711@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711#issuecomment-391156879
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the logic Buildroot uses for CMake packages:

- https://github.com/buildroot/buildroot/blob/master/package/pkg-cmake.mk
- https://github.com/buildroot/buildroot/blob/master/support/misc/toolchainfile.cmake.in

They seem to use a toolchain file that eventually sets `set(CMAKE_SYSTEM_NAME Buildroot)`.
