From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Clean up / normalize java references and make icedtea the default jre / jdk
Date: Fri, 02 Jan 2015 17:30:40 +0000
Message-ID: <5526.c68544576@nixpkgs.nixlore.dev>
In-Reply-To: <5526@nixpkgs.nixlore.dev>
References: <5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5526#issuecomment-68544576
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My motivation is somewhat similar. Iced tea provides a small set of patches
on top of a hand picked stable openjdk release. This gives some additional
functionality to bring openjdk more in line with oraclejdk. On top of this
it makes sense from an end user standpoint since it means they don't need a
copy of openjdk in their nix store when pulling from cache. Ideally we
would do away with openjdk entirely as many other distros already have. I
wonder if we could build iced tea with the openjdk bootstrap kit instead of
openjdk itself.
On Jan 2, 2015 3:44 AM, "Michael Raskin" notifications@github.com wrote:

> > I don't have a /etc/.java and I've never had issues with that.
> 
> Some version of VUE with some version of OpenJDK did require it; then it
> stopped working but openjdk->icedtea change helped.
> 
> /jdk/src/solaris/classes/java/util/prefs/FileSystemPreferences.java
> has references to /etc/.java/ and I was in a situtation where it
> actually lead to attempts to write to the /etc/.java/ directory.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5526#issuecomment-68521466.
