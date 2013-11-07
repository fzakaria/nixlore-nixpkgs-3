From: "nougad" <nougad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 07 Nov 2013 10:15:25 +0000
Message-ID: <1157.c27951189@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27951189
X-GitHub-Login: nougad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line only occurs without the symlink I made. If I create the symlink it says:

   checking Mac OS X deployment target... 10.9 (/Developer/SDKs/MacOSX10.9.sdk)

But the build still fails with the error.

xcodebuild is for determining the xcode version and doing workarounds for <3.2 and version 4.2. But due xcodebuild binary is not found the version is set to 0.0 which is < 3.2 and so maybe this leads to an error? I don't know what `SplitObjsBroken=YES` is doing.
