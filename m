From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 0.24.0 -> 0.25.1
Date: Thu, 09 May 2019 21:57:09 +0000
Message-ID: <61097.c491083148@nixpkgs.nixlore.dev>
In-Reply-To: <61097@nixpkgs.nixlore.dev>
References: <61097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61097#issuecomment-491083148
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 0.25.1, looks like the WORKSPACE is more comprehensive and loading a bunch of rules:

```
load("@io_bazel_skydoc//:setup.bzl", "skydoc_repositories")

skydoc_repositories()

load("@io_bazel_rules_sass//:package.bzl", "rules_sass_dependencies")

rules_sass_dependencies()

load("@build_bazel_rules_nodejs//:defs.bzl", "node_repositories")

node_repositories()

load("@io_bazel_rules_sass//:defs.bzl", "sass_repositories")
```

All of those will hydrate files from the internet.
