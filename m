From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 14 Jul 2020 21:32:37 +0000
Message-ID: <9682.c658424656@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-658424656
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# The Answer to the Original Issue
(Can @mayhewluke or one of the nix maintainers add a version of this answer to the top? Because I just wasted 2.5 hours reading and attempting to understand this whole thread, when all I needed was @lazamar's criminally underrated comment)

## Step 0: Find the Version you Want
Find (almost) all versions of a package using [lazamar's absolutely amazing online tool](https://lazamar.co.uk/nix-versions)

### For example:

I wanted `ruby 2.5` so I searched for `ruby` and found:
| Name        | Version           | Hash |
| ------------- |:-------------:| --------------------------------------------|
| ruby      | 2.5.5 | `67912138ea79c9690418e3c6fc524c4b06a396ad` |

## Step 1: Install that version using its Hash

### (I only know this because because clicking the hash on @lazamar's site explains it)

To install that `ruby 2.5.5` version globally I ran
```
nix-env --install ruby -f https://github.com/NixOS/nixpkgs-channels/archive/67912138ea79c9690418e3c6fc524c4b06a396ad.tar.gz
```
To use that version of ruby in a nix-shell run
```
nix-shell -p ruby -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/67912138ea79c9690418e3c6fc524c4b06a396ad.tar.gz
```
To require/use that version of ruby in a nix-script run
```
let
     pkgs = import (builtins.fetchGit {
         # Descriptive name to make the store path easier to identify                
         name = "my-old-revision";                                                 
         url = "https://github.com/nixos/nixpkgs-channels/";                       
         ref = "refs/heads/nixpkgs-unstable";                     
         rev = "67912138ea79c9690418e3c6fc524c4b06a396ad";                                           
     }) {};                                                                           

     myPkg = pkgs.ruby
in
...
```
