From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 2019-01-12
Date: Sat, 19 Jan 2019 10:26:07 +0000
Message-ID: <53840.c455767933@nixpkgs.nixlore.dev>
In-Reply-To: <53840@nixpkgs.nixlore.dev>
References: <53840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53840#issuecomment-455767933
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, doesn’t build (on Linux):

```
ERROR: /build/source/config/BUILD.bazel:3:1: no such package '@in_gopkg_yaml_v2//': failed to fetch in_gopkg_yaml_v2: 2019/01/19 10:24:31 unrecognized import path "gopkg.in/yaml.v2"
 and referenced by '//config:go_default_library'
ERROR: /build/source/BUILD.bazel:11:1: no such package '@com_github_abbot_go_http_auth//': failed to fetch com_github_abbot_go_http_auth: # cd .; git clone https://github.com/abbot/go-http-auth /build/output/external/com_github_abbot_go_http_auth
Cloning into '/build/output/external/com_github_abbot_go_http_auth'...
error: could not lock config file /build/output/external/com_github_abbot_go_http_auth/.git/config: No such file or directory
fatal: could not set 'remote.origin.fetch' to '+refs/heads/*:refs/remotes/origin/*'
2019/01/19 10:24:31 exit status 128
 and referenced by '//:go_default_library'
ERROR: /build/source/config/BUILD.bazel:3:1: no such package '@in_gopkg_yaml_v2//': failed to fetch in_gopkg_yaml_v2: 2019/01/19 10:24:31 unrecognized import path "gopkg.in/yaml.v2"
 and referenced by '//config:go_default_library'
ERROR: Evaluation of query "deps(//:bazel-remote)" failed: errors were encountered while computing transitive closure
```

Also I’m confused about the `ofborg` build error for linux, we don’t use oraclejdk for bazel.
