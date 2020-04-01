From: "c0d1f1ed" <c0d1f1ed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 01 Apr 2020 13:49:44 +0000
Message-ID: <83874.c607261213@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-607261213
X-GitHub-Login: c0d1f1ed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I'm the lead of SwiftShader. Thanks for your interest in providing it as a package in NixOS!

As responded on https://bugs.chromium.org/p/swiftshader/issues/detail?id=146, we can't guarantee that building it with an external LLVM library will result in correct behavior.

The libvulkan.so.1 binary is just a renamed copy of libvk_swiftshader.so. The latter is to be used as an ICD, while the former can be used on systems that lack a Vulkan Loader or for which we wish to skip it. That should probably only be done for testing purposes, so it can be left out of the package.
