From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Wed, 08 Aug 2018 07:48:29 +0000
Message-ID: <44616.c411318405@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-411318405
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a lot of experience in the *blas sphere. Here is my understanding:

* openblas is the cross-platform version.
* The platform-native versions are usually better performance-wise.
* Then there is atlas which I don't know what role is playing but is currently broken in master. It looks like it would be API-compatible with the Accelerate.framework.

Roads that I see could be tried:

1. (a) The Accelerate.framework distributed with nixpkgs is not complete. drill down why it's missing the .so files. (b) Add a lib/ folder to the Accelerate derivation output for the renamed .dylib files.
2. Try to fix the caffe CMake detection and always use openblas
3. Fix the atlas compilation and use that instead of Accelerate.framework

What should I do next?
