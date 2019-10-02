From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Wed, 02 Oct 2019 18:10:17 +0000
Message-ID: <70219.c537614179@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-537614179
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay.  It'd be nice if we could make a better error message, but I think I have to learn a lot more about Bazel before I can propose a way to do that.  Thanks for having a look!

In the meantime, I tested a bit more and found that only `--host_javabase='@local_jdk//:jdk'` and `--java_toolchain='@bazel_tools//tools/jdk:toolchain_hostjdk8'` are necessary, I can leave off `--javabase='@local_jdk//:jdk'` and the tutorial still builds.
