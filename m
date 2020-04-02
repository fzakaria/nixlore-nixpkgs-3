From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Thu, 02 Apr 2020 04:39:54 +0000
Message-ID: <83874.c607616483@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-607616483
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately building with an external LLVM package is not desirable. We make changes to our fork of LLVM when necessary. For example LLVM 7 had bugs in its coroutine support. We use that to implement control barriers. So using upstream LLVM 7 instead could produce subtle breakages (we did contribute the patch back to LLVM, but I'm not sure if that made it into the 7 release, and we can't guarantee that in the future). We also minimize the build size and alter the LLVM build config from the default, so using an external build instead may produce a larger library with additional dependencies that can cause issues which don't occur with our build.

> As responded on https://bugs.chromium.org/p/swiftshader/issues/detail?id=146, we can't guarantee that building it with an external LLVM library will result in correct behavior.

I think given this, along with the fact that building with the in-tree LLVM was so easy we should keep it as the swiftshader team suggests.

> The libvulkan.so.1 binary is just a renamed copy of libvk_swiftshader.so. The latter is to be used as an ICD, while the former can be used on systems that lack a Vulkan Loader or for which we wish to skip it. That should probably only be done for testing purposes, so it can be left out of the package.

Done.

@Ralith and @doronbehar, if you agree with the above, I suppose all that's left would be to test using swiftshader as a graphics device for NixOS, or perhaps that could wait for a separate PR.
