From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: replace patch with patchShebangs and substituteInPlace
Date: Wed, 01 Mar 2017 23:09:31 +0000
Message-ID: <23262.c283501670@nixpkgs.nixlore.dev>
In-Reply-To: <23262@nixpkgs.nixlore.dev>
References: <23262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23262#issuecomment-283501670
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No its /nix/store/0hpb36bywgwxwycxj3qd5qk4kvfk07jm-bazel-0.4.4/bin/bazel (built from c2d4b14637) on NixOS.

Strange thing is, I was able to get it working at some point in time, but not anymore.

```
$ cat src/BUILD 
genrule(
    name = "hello",
    outs = ["hello_world.txt"],
    cmd = "echo Hello World > $@",
    local = 1,
)

$ bazel build //src:hello  --verbose_failures
INFO: Found 1 target...
ERROR: /home/gmaudoux/releng/workspace/survey/bazel/src/BUILD:1:1: Executing genrule //src:hello failed: bash failed: error executing command 
  (cd /home/gmaudoux/.cache/bazel/_bazel_gmaudoux/a9cb2f22b8c4959768b7ee711562e6a5/execroot/bazel && \
  exec env - \
    LD_LIBRARY_PATH=/run/opengl-driver/lib:/nix/store/blfi57w6szqpq21fkzlc08vyp5dz0ajk-gcc-5.4.0-lib/lib \
    PATH=/home/gmaudoux/bin:/run/wrappers/bin:/home/gmaudoux/.nix-profile/bin:/home/gmaudoux/.nix-profile/sbin:/home/gmaudoux/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec:/home/gmaudoux/lvl/tools/cadp/com:/home/gmaudoux/lvl/tools/cadp/bin.x64:/home/gmaudoux/.cabal/bin:/sbin:/usr/sbin:/nix/store/kqgsxnw8zgpy4r5jcdr9hfjhn0nzh5nn-openjdk-8u121b13/bin:/nix/store/ws967rii65nbzvabprpr3k6lpm744n6s-gcc-5.4.0/bin \
  /bin/bash -c 'source external/bazel_tools/tools/genrule/genrule-setup.sh; echo Hello World > bazel-out/local-fastbuild/genfiles/src/hello_world.txt'): com.google.devtools.build.lib.shell.BadExitStatusException: Process exited with status 1.
process-wrapper: execvp("/bin/bash", ...): No such file or directory
Target //src:hello failed to build
INFO: Elapsed time: 1.416s, Critical Path: 0.01s
```
