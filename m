From: "jamesthompson" <jamesthompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: remove
Date: Tue, 01 Sep 2020 12:13:11 +0000
Message-ID: <68469.c684807599@nixpkgs.nixlore.dev>
In-Reply-To: <68469@nixpkgs.nixlore.dev>
References: <68469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68469#issuecomment-684807599
X-GitHub-Login: jamesthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this can be fixed if you just tell bazel to use the local jdk provisioned within the nix build env
I have this in my .bazelrc file. Not sure how you would override this in the nix bazel build function call...
```
build --host_javabase='@local_jdk//:jdk'
build --java_toolchain='@bazel_tools//tools/jdk:toolchain_hostjdk8'
```
