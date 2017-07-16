From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sun, 16 Jul 2017 08:59:40 +0000
Message-ID: <27344.c315595414@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-315595414
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukeadams: Great. Just wanted to check (commit order).

As for "git bisect" checking. I mostly just _think_ about the commit sequence. To actually verify it you have to do some building. Or a lot, depending on PR rebuild footprint and number of commits.

I run ```nox-review wip --against @{u} && nix-check-before-push.sh```, where nix-check-before-push.sh is

```
nix-env -f . -qa \* --meta --xml --drv-path --show-trace >/dev/null || { echo FAILED; exit 1; }
nix-build pkgs/top-level/release.nix -A tarball || { echo FAILED; exit 1; }
```

And that you'd have to run on each commit. You can do ```git checkout myfeature~N && that_check_command_above``` and change ```N=0...``` until you're back at the commit you branched out from.

I tried to build this PR on top of master and got this failure in the end (NixOS, x86_64-linux):

```
$ nox-review wip --against @{u}
...
209: Test command: /nix/store/1vcp949ka9qnyp6dfv4s9pgjda57vk4x-bash-4.4-p12/bin/sh "/tmp/nix-build-gnuradio-3.7.11.drv-0/gnuradio-3.7.11/build/gr-wavelet/python/wavelet/qa_classify_test.sh"
209: Test timeout computed to be: 9.99988e+06
Scanning dependencies of target gui
209: ....
209: ----------------------------------------------------------------------
209: Ran 4 tests in 0.003s
209:
209: OK
209/209 Test #209: qa_classify ..........................   Passed    0.71 sec

99% tests passed, 1 tests failed out of 209

Total Test time (real) = 208.71 sec

The following tests FAILED:
        196 - qa_qtgui (Failed)
Errors while running CTest
make: *** [Makefile:152: test] Error 8
builder for ‘/nix/store/4syq5hckgf8vdd9f0np395gqxri5cm6r-gnuradio-3.7.11.drv’ failed with exit code 2
error: build of ‘/nix/store/4syq5hckgf8vdd9f0np395gqxri5cm6r-gnuradio-3.7.11.drv’ failed
The invocation of "nix-build -A gnuradio-gsm -A gnuradio-osmosdr -A gnuradio-nacl -A libosmocore -A inspectrum -A gplates -A qwt6_qt4 -A gnuradio -A gnuradio-rds -A gnuradio-with-packages -A gnuradio-ais -A gqrx /home/bfo/proj/code/forks/nixpkgs-master" failed
```

Some small nitpick I found after a 2nd look. You don't _have_ to fix them, but it'd be nice.
* Commit style for version bumps is "qwt6_qt4: 6.1.2 -> 6.1.3", not "qwt6_qt4: [6.1.2->6.1.3]"
* Some trailing whitespace added various places. Spot them with "git log -p".
