From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.0 -> 1.1
Date: Wed, 23 Oct 2019 11:49:01 +0000
Message-ID: <71612.c545405676@nixpkgs.nixlore.dev>
In-Reply-To: <71612@nixpkgs.nixlore.dev>
References: <71612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71612#issuecomment-545405676
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli The preexisting failure you mention is a different one. I can't find `bazel.tests` on hydra, so I'm not sure if this failure is preexisting or not, if I try to build it on `master` I get:
```
$   nix-build -A bazel.tests
...
building '/nix/store/hw5gc3k552qxlxsnfhwa7wv0miy9vj7v-bazel-extracted-homedir.drv'...
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
INFO: Writing tracer profile to '/private/var/tmp/_bazel_uri/f0a8ba7d540c97e00b10579823ad40f8/command.profile.gz'
oh no! install_base: /var/tmp/_bazel_uri/install/657cd4cb9e53a7fefb922907cea40492 but we are trying to copy /private/var/folders/0d/f45mrlw51yj0fn50bs44xych0000gn/T/nix-build-bazel-extracted-homedir.drv-0/tmp.ggAbP92PJ0/.cache/bazel/_bazel_nixbld to /nix/store/q6mkbl93x51iqrs02kglg1q3kzs92006-bazel-extracted-homedir instead!
builder for '/nix/store/hw5gc3k552qxlxsnfhwa7wv0miy9vj7v-bazel-extracted-homedir.drv' failed with exit code 1
cannot build derivation '/nix/store/v2mdj058ii3h9vkcwbcpqs4zq6nzb2q6-bazel-test-shebangs.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2bism00fj4rvff5x10w853kvf95cic7r-bazel-test-cpp.drv', '/nix/store/3hrq5v09yh89f8ng8pgaw12dqj0dxmdj-bazel-test-bash-tools.drv', '/nix/store/6fci9c1hjkgi26yi2apk2ncwqxxdy802-bazel-test-cpp.drv', '/nix/store/72ipr99sdanvflnk2dvfkjwyyh31yp3y-bazel-test-protocol-buffers.drv', '/nix/store/b58zm3zcag37g1bq0xnf8dlnr6ys0jfh-bazel-test-protocol-buffers.drv', '/nix/store/ccyzm62y83n8yw5kqpm5x316px361xm3-bazel-test-cpp.drv', '/nix/store/inqpjj71b2mx67l8cnwv20h9v3syx6pb-bazel-test-bash-tools.drv', '/nix/store/q5dal7hn6fw798hhk3c0d3n3v80is2av-bazel-test-builtin-rules.drv', '/nix/store/v2mdj058ii3h9vkcwbcpqs4zq6nzb2q6-bazel-test-shebangs.drv', '/nix/store/wkwk1jxay1hh3phpc4j5xyc1az9kfqpg-bazel-test-builtin-rules.drv', '/nix/store/zbw8xp6jip2h150cxwll12hw7bfanay7-bazel-test-cpp.drv' failed
```
