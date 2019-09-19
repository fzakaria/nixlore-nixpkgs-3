From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gitlab: 12.1.6 -> 12.2.3
Date: Thu, 19 Sep 2019 19:21:45 +0000
Message-ID: <67770.c533272119@nixpkgs.nixlore.dev>
In-Reply-To: <67770@nixpkgs.nixlore.dev>
References: <67770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67770#issuecomment-533272119
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build on my NixOS 19.09 server:

log
```

### Building gitlab-zip-metadata
go build -ldflags "-X main.Version=8.8.1" -tags "tracer_static tracer_static_jaeger" -o /build/source/gitlab-zip-metadata gitlab.com/gitlab-org/gitlab-workhorse/cmd/gitlab-zip-metadata
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/bin
  Gem home: /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0
Building native extensions. This could take a while...
### Building gitlab-workhorse
go build -ldflags "-X main.Version=8.8.1" -tags "tracer_static tracer_static_jaeger" -o /build/source/gitlab-workhorse gitlab.com/gitlab-org/gitlab-workhorse
Successfully installed github-linguist-6.4.1
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1
shrinking /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/lib/linguist/linguist.so
shrinking /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/ext/linguist/strndup.o
wrong ELF type
shrinking /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/ext/linguist/linguist.o
wrong ELF type
shrinking /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/ext/linguist/linguist.so
shrinking /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/ext/linguist/lex.linguist_yy.o
wrong ELF type
shrinking /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/extensions/x86_64-linux/2.6.0/github-linguist-6.4.1/linguist/linguist.so
patching script interpreter paths in /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1
/nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/bin/git-linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/1agnq6dzfm68n6dkk05m1j0bjc30ycw0-ruby-2.6.4/bin/ruby"
/nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1/lib/ruby/gems/2.6.0/gems/github-linguist-6.4.1/bin/linguist: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/1agnq6dzfm68n6dkk05m1j0bjc30ycw0-ruby-2.6.4/bin/ruby"
checking for references to /build/ in /nix/store/kk96k065d38fz1vq1mpq929y9cwlb9lg-ruby2.6.4-github-linguist-6.4.1...
wrong ELF type
wrong ELF type
wrong ELF type
building '/nix/store/xv1fmbbagaka6f1v1lcca7ps3sy4jhcj-ruby2.6.4-gitlab-gollum-rugged_adapter-0.4.4.2.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/jafmxk01zp10jx72pj13137i637lz1js-ruby2.6.4-gitlab-gollum-rugged_adapter-0.4.4.2/lib/ruby/gems/2.6.0/bin
  Gem home: /nix/store/jafmxk01zp10jx72pj13137i637lz1js-ruby2.6.4-gitlab-gollum-rugged_adapter-0.4.4.2/lib/ruby/gems/2.6.0
Successfully installed gitlab-gollum-rugged_adapter-0.4.4.2
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jafmxk01zp10jx72pj13137i637lz1js-ruby2.6.4-gitlab-gollum-rugged_adapter-0.4.4.2
patching script interpreter paths in /nix/store/jafmxk01zp10jx72pj13137i637lz1js-ruby2.6.4-gitlab-gollum-rugged_adapter-0.4.4.2
checking for references to /build/ in /nix/store/jafmxk01zp10jx72pj13137i637lz1js-ruby2.6.4-gitlab-gollum-rugged_adapter-0.4.4.2...
building '/nix/store/7n3jy9x9vghwn4cc26miwhqll7h8b2z7-ruby2.6.4-licensee-8.9.2.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
buildFlags:
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/00mrhx2qs8j703lihs652v2njqn3rcgz-ruby2.6.4-licensee-8.9.2/lib/ruby/gems/2.6.0/bin
  Gem home: /nix/store/00mrhx2qs8j703lihs652v2njqn3rcgz-ruby2.6.4-licensee-8.9.2/lib/ruby/gems/2.6.0
Successfully installed licensee-8.9.2
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/00mrhx2qs8j703lihs652v2njqn3rcgz-ruby2.6.4-licensee-8.9.2
patching script interpreter paths in /nix/store/00mrhx2qs8j703lihs652v2njqn3rcgz-ruby2.6.4-licensee-8.9.2
/nix/store/00mrhx2qs8j703lihs652v2njqn3rcgz-ruby2.6.4-licensee-8.9.2/lib/ruby/gems/2.6.0/gems/licensee-8.9.2/bin/licensee: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/1agnq6dzfm68n6dkk05m1j0bjc30ycw0-ruby-2.6.4/bin/ruby"
checking for references to /build/ in /nix/store/00mrhx2qs8j703lihs652v2njqn3rcgz-ruby2.6.4-licensee-8.9.2...
building '/nix/store/frdg1h74yc22kp4d0pk5flig61jxnnh2-source.drv'...

trying https://gitlab.com/api/v4/projects/gitlab-org%2Fgitaly/repository/archive.tar.gz?sha=v1.59.2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2664k    0 2664k    0     0  2180k      0 --:--:--  0:00:01 --:--:-- 2182k
unpacking source archive /build/archive.tar.gz?sha=v1.59.2
building '/nix/store/p922i4q7lqd8m49n56vlnxj1q2szzpll-gitaly-env.drv'...
created 330 symlinks in user environment
building '/nix/store/hm1ip909xrshl727cv0axgzpw5jkirbg-source.drv'...

trying https://gitlab.com/api/v4/projects/gitlab-org%2Fgitlab-ce/repository/archive.tar.gz?sha=v12.2.3
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
installing
install flags: SHELL=/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/bash PREFIX=\$\(out\) VERSION=8.8.1 GOCACHE=\$\(TMPDIR\)/go-cache install
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for '/nix/store/hm1ip909xrshl727cv0axgzpw5jkirbg-source.drv' failed with exit code 1
cannot build derivation '/nix/store/b7m80z54355440vgwvdc9vcrwnxp6g1x-gitlab-12.2.3.drv': 1 dependencies couldn't be built
building '/nix/store/pqp172hjrlb1dzvb4fqjnz334amqvab2-sys-953cdad.drv'...
building '/nix/store/s62glnd9hsd5mxd0i4c8zjvmjjz6b0lw-wrapped-ruby-gitaly-env.drv'...
cannot build derivation '/nix/store/rw5lxxc0r862x3pai44lcq5qap0gmrb2-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v7gcbbryvfb8pmxpgbzpr65j1k2iycbq-gitlab-rails.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qkvm3jgz6qfmqjr63i1r22z6s4995dkg-gitlab-rake.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/077ag2dkwdjz61589dv8fxc0n7gbs0hx-unit-gitlab-sidekiq.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s8ydjn5hlvp447kli027mv899wzy1sil-unit-gitlab-workhorse.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hadzbi493gj83p8jn59a6v45qgxla7r0-unit-gitlab.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3d4lrz9m134hwlpajwrdxj5vh0ci31zy-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3if7s6nlk3jvpfy5pjjwpgi4jvx39a0q-system-path.drv': 1 dependencies couldn't be built

```
