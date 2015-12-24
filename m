From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Thu, 24 Dec 2015 13:59:29 +0000
Message-ID: <11915.c167115702@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-167115702
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think we can modify the `libnative-platform.so`, that is just a dependency Gradle pulls in.
I am going to investigate if I can convince Gradle to place it somewhere else.
However, how would that help? It would still need `libstdc++` on `LD_LIBRARY_PATH`, would it not?
