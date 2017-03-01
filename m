From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: replace patch with patchShebangs and substituteInPlace
Date: Wed, 01 Mar 2017 11:41:23 +0000
Message-ID: <23262.c283318814@nixpkgs.nixlore.dev>
In-Reply-To: <23262@nixpkgs.nixlore.dev>
References: <23262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23262#issuecomment-283318814
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch broke bazel for me.
```
ERROR: /.../src/BUILD:1:1: Executing genrule //src:hello failed: bash failed: error executing command /bin/bash -c 'source external/bazel_tools/tools/genrule/genrule-setup.sh; echo Hello World > bazel-out/local-fastbuild/genfiles/src/hello_world.txt': com.google.devtools.build.lib.shell.BadExitStatusException: Process exited with status 1.
process-wrapper: execvp("/bin/bash", ...): No such file or directory
Target //src:hello failed to build
```
