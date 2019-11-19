From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pymc3 does not install on macos
Date: Tue, 19 Nov 2019 17:18:54 +0000
Message-ID: <73034.c555613393@nixpkgs.nixlore.dev>
In-Reply-To: <73034@nixpkgs.nixlore.dev>
References: <73034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73034#issuecomment-555613393
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report and sorry for the delay in the followup. I checked on Linux and it seems to be okay. Unfortunately I don't have a Mac to figure out what is going on there.

The error is that it isn't finding `g++` in the path in the development environment. I'm guessing then maybe `g++` isn't part of the stdenv on mac? Or maybe the mac bash isn't compatible with the `type -P` builtin I used instead of `which`? Do you know if this is the case? What do you get if you do

```
$ nix-shell --pure -p stdenv
$ which g++
$ type -P g++
```
