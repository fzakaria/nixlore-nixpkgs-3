From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update the packaged Bazel to 0.3.2, and also make it actually work.
Date: Sun, 09 Oct 2016 04:33:26 +0000
Message-ID: <19380.rc82514518@nixpkgs.nixlore.dev>
In-Reply-To: <19380.patch.81c82bb5d6ff@nixpkgs.nixlore.dev>
References: <19380@nixpkgs.nixlore.dev> <19380.patch.81c82bb5d6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19380#discussion_r82514518
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/java_stub_template.patch b/pkgs/development/tools/build-managers/bazel/java_stub_template.patch
> @@ -0,0 +1,16 @@
> [...]
> +
> +diff --git a/src/main/java/com/google/devtools/build/lib/bazel/rules/java/java_stub_template.txt b/src/main/java/com/google/devtools/build/lib/bazel/rules/java/java_stub_template.txt
> +index f77051f..fbf367a 100644
> +--- a/src/main/java/com/google/devtools/build/lib/bazel/rules/java/java_stub_template.txt
> ++++ b/src/main/java/com/google/devtools/build/lib/bazel/rules/java/java_stub_template.txt
> +@@ -1,4 +1,4 @@
> +-#!/bin/bash --posix
> ++#!/usr/bin/env bash

You might want to add `set -o posix` if that could affect things in the stub script
