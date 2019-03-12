From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Tue, 12 Mar 2019 06:55:02 +0000
Message-ID: <57120.c471879454@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471879454
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cctools is released by Apple as free software so we don't think there is any issue there. Our usage of some SDKs like Cocoa and Foundation is a legitimate concern though.

Why are you using cctools-port then?

> There are other benefits besides the licensing issue though. Because we build the toolchain ourselves, we aren't tied to the often out-of-date toolchain that is preinstalled on macOS. The user doesn't even need CommandLineTools or Xcode.app installed, because the whole toolchain is free software and they can just download it from the binary cache. We don't have to rely on the user having the right Xcode version installed before we can compile things.

Yes that's a nice feature but that doesn't go away if you just bundle the official SDK. The latest version of the SDK should be bundled. Supporting the latest versions seems much more important than older ones.
Bundling multiple versions of the SDK results in a lot of support complexity for nixpkgs on Darwin.
According to https://en.wikipedia.org/wiki/Xcode#Xcode_7.0_-_10.x_(since_Free_On-Device_Development) with Xcode 10.1 you would support High Sierra and up. Thats good. If one doesn't want to update he also needs to use an older version of nixpkgs.

> I definitely want Nix on macOS to be production ready. For things like C/C++ and Haskell I would hesitantly say it is but other languages there is definitely a lot of work to do. I definitely understand the frustration with the differences from the official Apple SDK though.

How can it ever be production ready on C/C++ if you bundle development libraries in a version not used by Apple? You are creating your own macOS development environment which might be considered production ready but because upstream projects develop and test against the official SDK you are opening the door for chaos.
Even if you get all packages to build there will be a lot of runtime issues hidden because no one supports you at testing.

> In this case, I'm not sure if using the official SDK would completely fix the issue. If you had a pre-APFS Xcode version installed and updated to High Sierra you would see this problem too.

If I update the OS I need to expect that things might not work anymore and I need to update development libraries too. If my project still works I am lucky but there might be bugs no one knows about yet. I might even need to fix my project, that's how it is.
