From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtksourceview build broken on staging
Date: Tue, 29 Jan 2019 19:18:28 +0000
Message-ID: <54894.c458670581@nixpkgs.nixlore.dev>
In-Reply-To: <54894@nixpkgs.nixlore.dev>
References: <54894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54894#issuecomment-458670581
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fails on latest commit (34a936340f7475d422526f3516a53b4b05f5fe74) on staging.

```
[root@imac:~]$ nix run pantheon.elementary-code -f /home/davidak/nixpkgs
builder for '/nix/store/jgs0cwx4qm0g42f5v269p3jk107jvz11-gtksourceview-3.24.9.drv' failed with exit code 2; last 10 log lines:
  See testsuite/test-suite.log
  Please report to http://bugzilla.gnome.org/enter_bug.cgi?product=gtksourceview
  ============================================================================
  make[3]: *** [Makefile:1230: test-suite.log] Error 1
  make[3]: Leaving directory '/build/gtksourceview-3.24.9/testsuite'
  make[2]: *** [Makefile:1338: check-TESTS] Error 2
  make[2]: Leaving directory '/build/gtksourceview-3.24.9/testsuite'
  make[1]: *** [Makefile:1555: check-am] Error 2
  make[1]: Leaving directory '/build/gtksourceview-3.24.9/testsuite'
  make: *** [Makefile:654: check-recursive] Error 1
cannot build derivation '/nix/store/b0jhic5rzq0zplwxlfn2xzbq13va6av4-elementary-code-3.0.2.drv': 1 dependencies couldn't be built
[127 built (1 failed), 345 copied (1534.6 MiB), 352.0 MiB DL]
error: build of '/nix/store/b0jhic5rzq0zplwxlfn2xzbq13va6av4-elementary-code-3.0.2.drv' failed
```
