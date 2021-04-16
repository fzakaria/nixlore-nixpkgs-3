From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivations using maven are not deterministic
Date: Fri, 16 Apr 2021 03:09:18 +0000
Message-ID: <25686.c820875308@nixpkgs.nixlore.dev>
In-Reply-To: <25686@nixpkgs.nixlore.dev>
References: <25686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25686#issuecomment-820875308
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maven & Java are not inherently reproducible at the binary level.
Take a look at https://maven.apache.org/guides/mini/guide-reproducible-builds.html
Another good link is https://reproducible-builds.org/docs/jvm/

There are timestamps in the JAR files and I believe the ZIP file (JAR) have be given an explicit order both of which the plugin do.
Are you trying to use Maven + Nix to produce an artifact with a fixedOutputHash?
