From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Thu, 09 Aug 2018 19:26:14 +0000
Message-ID: <44196.c411869343@nixpkgs.nixlore.dev>
In-Reply-To: <44196@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#issuecomment-411869343
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a bit now, I've been thinking it would be nice if the `callPackage` mechanism could add an override function that would do the equivalent of adding another overlay and then re-evaluate the package.

The idea would be then be that you could also effect changes in all the dependencies of a package as well.  Typical examples would be where the dependent packages must also be changed or else you  windup with the final executable sucking in two different versions of the same shared library (you see this in some existing expressions with the version of boost or cuda libraries used in its dependencies).

I originally thought this might be what this pull request was, but, upon closer looking, I don't believe so. 
 I thought I would mention it here though as it does seem there is some significant overlap.

Thanks!  -Tyson

PS:  Technically, I expect, it could make sense to only apply the overlay to runtime dependencies (i.e., not to the build time ones).
