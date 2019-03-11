From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Mon, 11 Mar 2019 22:50:15 +0000
Message-ID: <57120.c471771267@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471771267
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cctools is released by Apple as free software so we don't think there is any issue there. Our usage of some SDKs like Cocoa and Foundation is a legitimate concern though.

There are other benefits besides the licensing issue though. Because we build the toolchain ourselves, we aren't tied to the often out-of-date toolchain that is preinstalled on macOS. The user doesn't even need CommandLineTools or Xcode.app installed, because the whole toolchain is free software and they can just download it from the binary cache. We don't have to rely on the user having the right Xcode version installed before we can compile things.

I definitely want Nix on macOS to be production ready. For things like C/C++ and Haskell I would hesitantly say it is but other languages there is definitely a lot of work to do. I definitely understand the frustration with the differences from the official Apple SDK though.

In this case, I'm not sure if using the official SDK would completely fix the issue. If you had a pre-APFS Xcode version installed and updated to High Sierra you would see this problem too.
