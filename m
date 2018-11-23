From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rpm-ostree:_2018.5_=E2=86=92_2019.1?=
Date: Fri, 23 Nov 2018 23:28:25 +0000
Message-ID: <50953.c441329381@nixpkgs.nixlore.dev>
In-Reply-To: <50953@nixpkgs.nixlore.dev>
References: <50953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50953#issuecomment-441329381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50953&attempt_id=fbe6f786-f6c3-45cf-9286-9bf412bbe62f)

Attempted: rpm-ostree

Partial log (click to expand)
```
./.libs/librpmostree-1.so: undefined reference to `curl_easy_strerror'
collect2: error: ld returned 1 exit status
linking of temporary binary failed: Command '[u'/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash', u'./libtool', u'--mode=link', u'--tag=CC', u'--silent', 'gcc', u'-o', u'/build/rpm-ostree-2018.9/tmp-introspectKaicdH/RpmOstree-1.0', u'-export-dynamic', '-g', '-O2', u'/build/rpm-ostree-2018.9/tmp-introspectKaicdH/RpmOstree-1.0.o', '-L.', 'librpmostree-1.la', u'-L/nix/store/cy7z69bxi3csm790hmxpilihac6a4v2k-glib-2.56.0/lib', u'-lgio-2.0', u'-lgobject-2.0', u'-Wl,--export-dynamic', u'-lgmodule-2.0', u'-pthread', u'-lglib-2.0']' returned non-zero exit status 1
make[2]: *** [/nix/store/j7zrbhpy1hizag3xhbr61qkglk6bwgjp-gobject-introspection-1.56.0/share/gobject-introspection-1.0/Makefile.introspection:160: RpmOstree-1.0.gir] Error 1
make[2]: Leaving directory '/build/rpm-ostree-2018.9'
make[1]: *** [Makefile:4237: all-recursive] Error 1
make[1]: Leaving directory '/build/rpm-ostree-2018.9'
make: *** [Makefile:1762: all] Error 2
builder for '/nix/store/1jz5mvs6lpapzpdrilaksygnx5aza9f5-rpm-ostree-2018.9.drv' failed with exit code 2
error: build of '/nix/store/1jz5mvs6lpapzpdrilaksygnx5aza9f5-rpm-ostree-2018.9.drv' failed
```
