From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sat, 18 Apr 2015 17:29:31 +0000
Message-ID: <7446.c94185300@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-94185300
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can easily set default configs like this:

# all-packages.nix

{
   aacSupport = true;
   mpd = callPackage ../servers/mpd {};
}

This assumes of course that mpd has this config option:

# mpd/default.nix

, aacSupport ? true, faad2

You can then trivially do a global and per-package override of the config 
value. Setting global aacSupport to null also should work to let packages pick 
their preferred local default(need to test to make sure).

Problems with this approach are:
- It's convention-based. There's no way to tell if something is a config 
  option, not even by its data type if its default is null. Thus, it's hard to 
  force people to document their options in a structured way
- Binary packages. Or rather, lack of them. Lots of people from Gentoo 
  initially crave use flags. Especially since they are effectively free unlike in 
  NixOS. But eventually convenience wins.
- Maintenance overhead. Correctly identifying all optional dependencies, 
  putting this knowledge into the derivation, adding asserts, testing at least 
  common option combinations takes quite some effort.

The first step could be finding out what config values are actually in use eg by 
grepping typical patterns like with\* or *support and trying to get rid of 
duplicates, introduce some config naming guidelines etc etc.

Documenting this would be nice too.

If you don't get tired of it by then... the sky is the limit ;)
