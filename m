From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Fri, 30 Sep 2016 16:44:13 +0000
Message-ID: <19064.c250793711@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-250793711
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW is there a script that generates maven dependencies list uses as maven repo?

Unfortunately, no. I manually went into `src/java` and tried building the pom with the maven repo overriden to  `.maven`, which caused all of the pom/jar/sha1 files to be fetched. Then it was just a matter of running `find .maven -name '*.pom' -o -name '*.sha1' -o -name '*.jar'` and cleaning up the paths, and stuffing that back in the script. A little tedious, I'm afraid.

In the time since I first packaged Mesos, @shlevy wrote https://github.com/NixOS/mvn2nix-maven-plugin, which we might want to take a stab at using instead.
