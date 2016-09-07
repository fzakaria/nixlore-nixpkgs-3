From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 14:12:04 +0000
Message-ID: <18386.c245292977@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386#issuecomment-245292977
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I haven't looked in detail at your [pull request](https://github.com/NixOS/nixpkgs/pull/15043) but it's good to see that some other people care about getting cross-compiling to work.

In my pull request, I wanted to avoid the circular importing between `top-level/default.nix` and `top-level/stdenv.nix`, because I found that confusing and unnecessary.  I was able to get rid of that just by changing a few lines, and moving the definition of `allPackages` to `top-level/default.nix`.  We can think of `allPackages` as a function that calls `top-level/default.nix` with all of its original arguments, but lets you override some of those arguments (e.g. to provide a `bootStdenv`).

I can see my pull request touches only 7 files compared to the 16 files touched in https://github.com/NixOS/nixpkgs/pull/15043 , and my pull request actually does make cross-compiling work, so I hope we can get it merged in faster. :pray:
