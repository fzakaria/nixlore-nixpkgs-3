From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: take into account system wide bazelrc configuration if it exists
Date: Wed, 04 Dec 2019 12:28:51 +0000
Message-ID: <74976.c561622783@nixpkgs.nixlore.dev>
In-Reply-To: <74976@nixpkgs.nixlore.dev>
References: <74976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74976#issuecomment-561622783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently abuse bazels `/etc/bazel.bazelrc` feature to "configure" nixpkgs bazel.

We patch bazel to read from `$out/etc/bazelrc` (causing #70911), and then append some config statements in there while building bazel.

We also use `wrapProgram` to append some options to the bazel binary directly: `--server_javabase="${runJdk}"`.

I think we use `$out/etc/bazelrc` simply because some of the arguments would need to be passed to the binary depending on `$argv[1]`, which requires a custom wrapper.

I think the cleanest way forward would probably be to simply patch the default locations hardcoded into the source code. Maybe there's even a way to configure those during runtime, I haven't really checked.

cc @aherrmann
