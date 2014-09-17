From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unable to compile/link on darwin
Date: Wed, 17 Sep 2014 03:39:06 +0000
Message-ID: <3592.c55845277@nixpkgs.nixlore.dev>
In-Reply-To: <3592@nixpkgs.nixlore.dev>
References: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592#issuecomment-55845277
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been unable to get a stdenv using #3661.

So that I can stop maintaining my local patch to nixpkgs, I did the following:

```
$ for file in libsystem_asl.dylib libsystem_configuration.dylib libsystem_configuration.dylib libsystem_malloc.dylib libsystem_platform.dylib  libsystem_pthread.dylib libsystem_stats.dylib
do
  sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.9.sdk/usr/lib/system/$file /usr/lib/system
done

# now a hello world C program compiles
$ nix-shell -p stdenv
[nix-shell:~]$ gcc hello.c 
```
