From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 2019-01-12 -> 2020-01-29
Date: Mon, 16 Sep 2019 04:25:35 +0000
Message-ID: <68471.c531636863@nixpkgs.nixlore.dev>
In-Reply-To: <68471@nixpkgs.nixlore.dev>
References: <68471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68471#issuecomment-531636863
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails:
```
ERROR: An error occurred during the fetch of repository 'in_gopkg_yaml_v2':
   failed to fetch in_gopkg_yaml_v2: 2019/09/16 04:23:06 unrecognized import path "gopkg.in/yaml.v2"
Loading: 15 packages loaded
Loading: 21 packages loaded
ERROR: /private/tmp/nix-build-bazel-remote-2019-08-21-deps.drv-0/source/config/BUILD.bazel:3:1: no such package '@in_gopkg_yaml_v2//': failed to fetch in_gopkg_yaml_v2: 2019/09/16 04:23:06 unrecognized import path "gopkg.in/yaml.v2"
 and referenced by '//config:go_default_library'
INFO: Call stack for the definition of repository 'com_google_cloud_go' which is a go_repository (rule definition at /private/tmp/nix-build-bazel-remote-2019-08-21-deps.drv-0/output/external/bazel_gazelle/internal/go_repository.bzl:122:17):
 - /private/tmp/nix-build-bazel-remote-2019-08-21-deps.drv-0/source/WORKSPACE:76:1
ERROR: An error occurred during the fetch of repository 'com_google_cloud_go':
   failed to fetch com_google_cloud_go: 2019/09/16 04:23:28 unrecognized import path "cloud.google.com/go"
ERROR: /private/tmp/nix-build-bazel-remote-2019-08-21-deps.drv-0/output/external/org_golang_x_oauth2/google/BUILD.bazel:3:1: no such package '@com_google_cloud_go//compute/metadata': failed to fetch com_google_cloud_go: 2019/09/16 04:23:28 unrecognized import path "cloud.google.com/go"
 and referenced by '@org_golang_x_oauth2//google:go_default_library'
ERROR: Evaluation of query "deps(//:bazel-remote)" failed: errors were encountered while computing transitive closure
Loading: 33 packages loaded
Loading: 33 packages loaded
builder for '/nix/store/3awlmls2m253bhlnj251p40qfqsprvr9-bazel-remote-2019-08-21-deps.drv' failed with exit code 2
error: build of '/nix/store/3awlmls2m253bhlnj251p40qfqsprvr9-bazel-remote-2019-08-21-deps.drv' on 'ssh://builder@sarov-mac' failed: builder for '/nix/store/3awlmls2m253bhlnj251p40qfqsprvr9-bazel-remote-2019-08-21-deps.drv' failed with exit code 2
builder for '/nix/store/3awlmls2m253bhlnj251p40qfqsprvr9-bazel-remote-2019-08-21-deps.drv' failed with exit code 1
cannot build derivation '/nix/store/1avgb7fkpg46sir5kq7fc1r6cx131kr0-bazel-remote-2019-08-21.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1avgb7fkpg46sir5kq7fc1r6cx131kr0-bazel-remote-2019-08-21.drv' failed
```
