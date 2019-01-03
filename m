From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.0.5 -> 1.1.2
Date: Thu, 03 Jan 2019 00:06:49 +0000
Message-ID: <52754.c451023850@nixpkgs.nixlore.dev>
In-Reply-To: <52754@nixpkgs.nixlore.dev>
References: <52754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52754#issuecomment-451023850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `nix-build -A tests.flatpak.x86_64-linux nixos/release.nix`, many tests fail with _Floating point exception_:

```
FAIL: flatpak/test-info@system.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-run@system,deltas.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-repo@collections.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-oci-registry@user.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-unsigned-summaries.sh.test (Child process exited with code 136)
FAIL: flatpak/test-oci-registry@system.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-build-update-repo.sh.test (Child process exited with code 136)
FAIL: flatpak/test-run@system,nodeltas.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-run@user,nodeltas.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-run@user,deltas.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-update-remote-configuration.sh.test (Child process exited with code 136)
FAIL: flatpak/test-info@user.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-override.sh.test (Child process exited with code 136)
FAIL: flatpak/test-extensions.sh.test (Child process exited with code 1)
FAIL: flatpak/test-bundle@system.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-repo@user.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-repo@system.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-repo@collections-server-only.wrap.test (Child process exited with code 136)
FAIL: flatpak/test-bundle@user.wrap.test (Child process exited with code 136)
```

```
Running test: flatpak/test-info@system.wrap.test
1..7
78293 metadata, 3735 content objects imported                                     
runtime/org.test.Platform/x86_64/master: 8592b48c2c50b4d5a146b04e7187a2b9f5ba3548811f28ba2444d6e886046a87
Updating appstream branch
Extracting icons for component org.test.Hello
Updating summary
Running web server: PYTHONUNBUFFERED=1 setsid python -m SimpleHTTPServer 0
Web server pid: 5313
Waiting for web server (1/300)...

Waiting for web server (2/300)...

Waiting for web server (3/300)...

Waiting for web server (4/300)...

Waiting for web server (5/300)...

Waiting for web server (6/300)...

Started web server 'python -m SimpleHTTPServer 0': process 5313 on port 38723
127.0.0.1 - - [02/Jan/2019 23:59:59] "GET /test/summary.sig HTTP/1.1" 200 -
127.0.0.1 - - [02/Jan/2019 23:59:59] "GET /test/summary HTTP/1.1" 200 -
Looking for matches…
127.0.0.1 - - [02/Jan/2019 23:59:59] "GET /test/summary.sig HTTP/1.1" 200 -
127.0.0.1 - - [02/Jan/2019 23:59:59] "GET /test/summary.sig HTTP/1.1" 200 -


/nix/store/x5nj18mi7rsxqylqhsyvsmg20grg31rm-flatpak-1.1.2-installedTests/libexec/installed-tests/flatpak/libtest.sh: line 304:  5384 Floating point exception${FLATPAK} ${U} install -y ${REPONAME}-repo org.test.Platform master
OK closing connection
fusermount: failed to unmount /tmp/test-flatpak-CEqpVk/runtime/doc: No such file or directory
FAIL: flatpak/test-info@system.wrap.test (Child process exited with code 136)
```

That does not seem to happen when running the tests outside of VM using `env XDG_DATA_DIRS=(nix-build -A flatpak.installedTests)/share nix-shell -p gnome-desktop-testing --run 'gnome-desktop-testing-runner flatpak/test-info@system.wrap.test'`
