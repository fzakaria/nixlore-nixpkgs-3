From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build by using internal gtest
Date: Wed, 26 Dec 2018 15:46:11 +0000
Message-ID: <52928.c449984001@nixpkgs.nixlore.dev>
In-Reply-To: <52928@nixpkgs.nixlore.dev>
References: <52928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52928#issuecomment-449984001
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the exact origin of 1.8.0, but when `GTEST_HOME` is not set, arrow-cpp uses `ExternalProject_Add(googletest_ep)` instead of `find_package(GTest)`: https://github.com/apache/arrow/blob/apache-arrow-0.11.1/cpp/cmake_modules/ThirdpartyToolchain.cmake#L489
This package build system is too convoluted. If our gtest does not match its expectations (static and not split), I'd let it use its own rather than patch it in Nixpkgs.
