From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-darwin build problem
Date: Sun, 17 Apr 2016 19:31:57 +0000
Message-ID: <14704.c211092856@nixpkgs.nixlore.dev>
In-Reply-To: <14704@nixpkgs.nixlore.dev>
References: <14704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14704#issuecomment-211092856
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin it builds now but again this priority conflict:

```
/nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/lib/libmysqld.18.dylib: fixing dylib
stripping (with flags -S) in /nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/lib  /nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/bin
strip: can't process non-object and non-archive file: /nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/lib/mysql/plugin/daemon_example.ini
strip: can't process non-object and non-archive file: /nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/bin/mysql_config
patching script interpreter paths in /nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib
/nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/jd4z1i8wyzcaaymk4mh41bdn2qw80bx9-bash-4.3-p42/bin/sh  "
building path(s) ‘/nix/store/xb5sx67kjmpvfx166q9wa6kphvjd4aa2-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/vsr0d0rdk4qbvpxgdk85gl09afn7lrc0-mariadb-10.1.9/bin/mysql_config’ and ‘/nix/store/p0jqcgfnaygmjp26wlh49bs11c09rqsq-mariadb-10.1.9-lib/bin/mysql_config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/88clrrxjcbdycqaax9npz1iricx4dzw3-user-environment.drv’ failed with exit code 2
error: build of ‘/nix/store/88clrrxjcbdycqaax9npz1iricx4dzw3-user-environment.drv’ failed
```
