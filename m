From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Sat, 09 Jan 2016 17:50:34 +0000
Message-ID: <11915.c170264942@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-170264942
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I meant to build nix expressions for each JAR that Gradle depends on.
Then we can take those Nix-built JARs and inject into the Gradle build rather than having the Gradle wrapper go to Maven Central.
I was not going to commit JARs, I phrased that wrong.

The option, I suppose would be to `fetchurl` all dependency JARs before building Gradle.
This would obviously take less work but we would be pulling binaries again.
