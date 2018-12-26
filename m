From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build by using internal gtest
Date: Wed, 26 Dec 2018 15:02:00 +0000
Message-ID: <52928.c449978208@nixpkgs.nixlore.dev>
In-Reply-To: <52928@nixpkgs.nixlore.dev>
References: <52928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52928#issuecomment-449978208
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arrow-cpp` has a custom FindGTest, it ignores cmake modules provided by gtest: https://github.com/apache/arrow/blob/apache-arrow-0.11.1/cpp/cmake_modules/FindGTest.cmake

I have just noticed that now `gtest` installs `libgtest_main.so` which can't be used as a `main`: gtest is right to assume that `libgtest_main` is static. EDIT: or may `main` of the program be defined in a shared library? EDIT2: it may.
