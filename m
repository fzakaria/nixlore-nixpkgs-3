From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde-frameworks-5.3.0 / plasma-5.0.2
Date: Sat, 11 Oct 2014 20:21:34 +0000
Message-ID: <4459.c58763212@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459#issuecomment-58763212
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging plasma is turning out to be a real pain. Upstream has all kinds of crazy CMake macros that make it difficult to extract accurate dependencies from `CMakeLists.txt`. It's not just a matter of guessing the names of packages, but guessing which dependencies need to be `propagated`, and things like that. I think for detecting dependencies, I may need to start scanning C and C++ sources for `#include` statements, and finding the packages that provide those headers. I'm open to other suggestions, though.
