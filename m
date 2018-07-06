From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.13.0 -> 0.15.0
Date: Fri, 06 Jul 2018 20:27:37 +0000
Message-ID: <42735.c403138457@nixpkgs.nixlore.dev>
In-Reply-To: <42735@nixpkgs.nixlore.dev>
References: <42735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-403138457
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux fail seems environmental. not sure about the other two.

I've been using the 0.15 since the PR was submitted and it works fine for me (NixOS x86_64).

There is one bug in the NixOS package i found, though the bug was present in previous nix versions as well. The --spawn_strategy=linux-sandbox is broken. Bazel always check if the system supports this strategy, and the test is implemented as running `/bin/true` in a sandbox. NixOS obviously does not have `/bin/true`, so the linux-sandbox is then not made available.

See https://github.com/bazelbuild/bazel/blob/bc898cabe7cece0cf868447392f6863cb134d85c/src/main/java/com/google/devtools/build/lib/sandbox/LinuxSandboxedSpawnRunner.java#L71-L73
