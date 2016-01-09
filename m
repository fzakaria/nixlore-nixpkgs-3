From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Sat, 09 Jan 2016 17:06:24 +0000
Message-ID: <11915.c170260233@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-170260233
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just picking this back up.
If I want to build Gradle from source, I will either need to allow it to connect to the network during build time (to pull its dependencies) or provide said dependencies beforehand (which I believe is Nix-preferred).
If I wanted to "source all the things", I would be willing to start pulling JAR archives into Nixpkgs.
In order to keep things organized, I would create a `java` folder inside `/development` and place the JARs in there.
Would it make sense for me to invest that kind of time? Once it is done, we could trivially start building other Java-based applications entirely from source as well (I am thinking about `maven`, `scala`, `kotlin` for example).
