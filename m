From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrainsjdk: 1036.1 ~> 1136.20 (based on build #181.4203)
Date: Wed, 10 Jan 2018 06:54:02 +0000
Message-ID: <33688.c356516017@nixpkgs.nixlore.dev>
In-Reply-To: <33688@nixpkgs.nixlore.dev>
References: <33688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33688#issuecomment-356516017
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer work at JetBrains, but here's the useful bit of information:

The version of jdk actually used by IDEs is specified in here: https://github.com/JetBrains/intellij-community/blob/b98a9ccc6b9e5ae05b71ed855a5c91dd9f6c6587/build/dependencies/gradle.properties#L4. In general, development builds of JDK are also published to bintray, so just blindly picking the latest version from bin tray is risky. Accidentally, this is exactly what I've done initially, so, for a while, NixOS users used JDK which was more bleeding edge than anything bundled with IDEs :)

So, I think the better approach to updating here is to go to the https://www.jetbrains.com/idea/download/#section=linux, note the build number (`173.4127` currently), find the corresponding branch: https://github.com/JetBrains/intellij-community/blob/173.4127/build/dependencies/gradle.properties and use the version from there `jdkBuild=u152b1024.8`.
