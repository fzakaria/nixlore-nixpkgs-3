From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Clean up / normalize java references and make icedtea the default jre / jdk
Date: Fri, 02 Jan 2015 11:44:28 +0000
Message-ID: <5526.c68521466@nixpkgs.nixlore.dev>
In-Reply-To: <5526@nixpkgs.nixlore.dev>
References: <5526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5526#issuecomment-68521466
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a /etc/.java and I've never had issues with that.

Some version of VUE with some version of OpenJDK did require it; then it
stopped working but openjdk->icedtea change helped.

/jdk/src/solaris/classes/java/util/prefs/FileSystemPreferences.java
has references to /etc/.java/ and I was in a situtation where it 
actually lead to attempts to write to the /etc/.java/ directory.
