From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Sat, 30 Mar 2019 07:06:35 +0000
Message-ID: <58147.c478215167@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-478215167
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `javac` is linked to Cocoa so I guess we need to use `install_name_tool` or build the jdk from source:

Yes. That seems like it should be done as part of the jdk nixpkg. I guess there is a reason that it's not been done.

I guess another alternative would be to use the official binary distributions of Bazel (at least for Darwin). I see that Ant, Gradle, Maven and SBT are all using binary distributions. As a result, they don't execute `javac` inside the sandbox.

I guess building from source is the Nix preference, but there are official binary Linux, Darwin and Windows builds of Bazel available.
