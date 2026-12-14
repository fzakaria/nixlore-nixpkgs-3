From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gradle: make Java use the IPv4 stack on darwin
Date: Mon, 14 Dec 2026 08:20:15 +0000
Message-ID: <602002.rc4910011417@nixpkgs.nixlore.dev>
In-Reply-To: <602002.patch.df88ffd2a195@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev> <602002.patch.df88ffd2a195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002#discussion_r4910011417
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214082015.j1fWgGwhxmBNAYasFXJptYoVe210YFIBpV4Y4_AmNc0@z>

> diff --git a/pkgs/development/tools/build-managers/gradle/init-darwin.gradle b/pkgs/development/tools/build-managers/gradle/init-darwin.gradle
> @@ -0,0 +1,12 @@
> +// Checkstyle, PMD and CodeNarc run in Gradle worker daemons, which start with
> +// an empty environment.  JAVA_TOOL_OPTIONS does not reach them, so they cannot
> +// connect to the build in the Darwin sandbox.
> +allprojects {

⭕ As far as I know `allprojects` will become a build error in Gradle 10 or 11. This goes back to the work that I started in #383115 but was never able to finish.
