From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 22:12:34 +0000
Message-ID: <45717.c417123657@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417123657
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting rid of top-level `fooPlatform` might be doable given it's fairly recent, even though there clearly appear to be Carnix-generated code that will break if it's removed. But I simply don't understand the desire to go and deliberately cause hassle to people using those names. If you simply change in-tree users of it to the single form of `stdenv.fooPlatform`, most people will copy paste that and get it right. Then most of the rest of the usages will most likely be noticed in code review, where there are (hopefully!) people watching out that code merged to Nixpkgs has at least some form of internal consistency (or if not, you're going to have consistency problems anyway).

The `configureFlags` situation was discussed previously and as far as I can tell the situation with passing arguments with spaces in lists is exactly the same as back then. This is based on @edolstra's comment here:  https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-242747833. So bringing that up again doesn't seem very useful, given that nothing has changed.

> I give you exhibit A, 7ade207, for a rename that never happened, and only got harder.

I am not sure what you mean with that commit reference. Is it that `buildInputs` didn't get renamed to `hostInputs`? That sounds like a good thing to me. The current name is just fine. No other cross compilation distro highlights that the "normal" dependencies as host/target/whatever dependencies either, they are just dependencies. OpenWRT has things like `DEPENDS:=+libuuid`, Yocto has `DEPENDS = "util-linux"`, Buildroot has  `E2FSPROGS_DEPENDENCIES = util-linux`. No mention of 'host' anywhere (though IIRC all of those don't use the autotools convention and call it 'target' instead).

As for deprecating `stdenv.system == "foo"` in favor of `stdenv.hostPlatform.system == "foo"` or `stdenv.isFoo` over `stdenv.hostPlatform.isFoo`, to me each day it feels more and more bad idea, because people who have no practical experience with cross compiling mix up `hostPlatform` and `targetPlatform` constantly (like, literally earlier in this thread). Thus given that `hostPlatform` checks make up like, >95% (yes, I calculated the percentage) of the checks in Nixpkgs, I definitely feel they should be special cased to the shorter forms so that the common form is short compared to the uber rare cases where needs to be used.
