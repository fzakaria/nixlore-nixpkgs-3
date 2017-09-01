From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for Agda packages?
Date: Fri, 01 Sep 2017 17:32:49 +0000
Message-ID: <19434.c326639869@nixpkgs.nixlore.dev>
In-Reply-To: <19434@nixpkgs.nixlore.dev>
References: <19434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19434#issuecomment-326639869
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference:

If you're developing a library, you might be able to use the agda builder. My `default.nix` looks something like:
```nix
{ pkgs ? import <nixpkgs>{} } :

pkgs.agda.mkDerivation (self: rec {
  name = "MyPackage";
  src = ./.;
  sourceDirectories = [ "." ];
  everythingFile = "MyPackage.agda";
  buildDepends = [ pkgs.AgdaStdlib ];
})
```
At least, `nix-build` will spit out some agda related stuff and doesn't report any error.

I'm still figuring out how to properly develop an executable. So far, my approach is to not build with nix at all and rather use an `.agda-lib` file, which looks something like this:
```
name: MyPackage
include: ./.
  , /nix/store/prnkg0xv0575svh8rs5kdlczfwdhv9i1-agda-stdlib-0.13/share/agda 
```
But I guess you might already know this based on your initial comment
>do you really have to manually specify libraries in a file to use them?

This way you can actually pass some more flags to the agda compiler, which allows you to compile your code into an executable. At least, this works if compiling to javascript. If you decide to compile using GHC, I'm seeing a whole lot of other problems regarding missing GHC libraries.

I'm still pretty new to Agda and Nix and neither of them seem particular UX friendly to me. I'm posting this mainly so other people might discover and/or learn more about the issue, since there is little to no literature regarding Nix & Agda.
