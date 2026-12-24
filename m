From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cherrypy: skip flaky test `test_0_Session` on macOS
Date: Thu, 24 Dec 2026 10:24:18 +0000
Message-ID: <606135.c8029652606@nixpkgs.nixlore.dev>
In-Reply-To: <606135@nixpkgs.nixlore.dev>
References: <606135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606135#issuecomment-8029652606
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606135`
Commit: `9c81363aadd3d837b2d809be12319a820e09c64d`

---
### `aarch64-darwin`

  ❌ 11 packages failed to build:

- hackneyed
- inkscape-extensions.textext
- python313Packages.cherrypy-cors
- python313Packages.pyalgotrade
- python313Packages.pylxd
- python313Packages.ws4py
- python314Packages.cherrypy-cors
- python314Packages.pyalgotrade
- python314Packages.pylxd
- python314Packages.ws4py
- scoutsuite

  ✅ 53 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- cwltool
- dblatexFull
- diagrams-as-code
- flexget
- hikounomizu
- inkscape
- inkscape-with-extensions
- k40-whisperer
- rep (kakounePlugins.rep)
- kube-diagrams
- lastversion
- lyra-cursors
- mnemosyne
- numix-cursor-theme
- pip-audit
- poetry
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-export
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-shell
- poetryPlugins.poetry-plugin-up
- python313Packages.cachecontrol
- python313Packages.cherrypy
- python313Packages.cwl-upgrader
- python313Packages.cwl-utils
- python313Packages.diagrams
- python313Packages.firebase-admin
- python313Packages.jaraco-abode
- python313Packages.jaraco-net
- python313Packages.lastversion
- python313Packages.mkdocs-rss-plugin
- python313Packages.osc-diagram
- python313Packages.pywebcopy
- python313Packages.schema-salad
- python313Packages.sphinx-toolbox
- python313Packages.staticmap3
- python314Packages.cachecontrol
- python314Packages.cherrypy
- python314Packages.cwl-upgrader
- python314Packages.cwl-utils
- python314Packages.diagrams
- python314Packages.firebase-admin
- python314Packages.jaraco-abode
- python314Packages.jaraco-net
- python314Packages.lastversion
- python314Packages.mkdocs-rss-plugin
- python314Packages.osc-diagram
- python314Packages.pywebcopy
- python314Packages.schema-salad
- python314Packages.sphinx-toolbox
- python314Packages.staticmap3

---

Error logs: `aarch64-darwin`

hackneyed
<pre>make-png.sh: alias: alias.36.png, 36px, 144 DPI
make-png.sh: could not determine Inkscape version
make-png.sh: could not determine Inkscape version
make-png.sh: alias: alias.72.png, 72px, 288 DPI
make-png.sh: could not determine Inkscape version
make-png.sh: color-picker: color-picker.24.png, 24px, 96 DPI
make-png.sh: could not determine Inkscape version
make: *** [GNUmakefile:634: alias.36.png] Error 1
make: *** Waiting for unfinished jobs....
make: *** [GNUmakefile:634: alias.48.png] Error 1
make: *** [GNUmakefile:634: alias.96.png] Error 1
make-png.sh: alias: alias.24.png, 24px, 96 DPI
make-png.sh: could not determine Inkscape version
make: *** [GNUmakefile:634: alias.60.png] Error 1
make: *** [GNUmakefile:634: color-picker.24.png] Error 1
make-png.sh: alias: alias.84.png, 84px, 336 DPI
make-png.sh: could not determine Inkscape version
make: *** [GNUmakefile:634: alias.72.png] Error 1
make: *** [GNUmakefile:634: alias.24.png] Error 1
make: *** [GNUmakefile:634: alias.84.png] Error 1</pre>

inkscape-extensions.textext
<pre>[TexText][INFO    ]: Checking for Inkscape 1.4.3...
[TexText][INFO    ]:    ...using &#x27;inkscape-executable&#x27; = &#x27;/nix/store/i21gq4ac7ibmc1nfd8spfkvivwlsxi35-inkscape-1.4.4/bin/inkscape&#x27; from settings.
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-87725-1366640819/source/textext/requirements_check.py&quot;, line 381, in find_inkscape
    import inkex.command as iec
ModuleNotFoundError: No module named &#x27;inkex&#x27;

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-87725-1366640819/source/setup.py&quot;, line 399, in &lt;module&gt;
    check_result = checker.check()
  File &quot;/nix/var/nix/builds/nix-87725-1366640819/source/textext/requirements_check.py&quot;, line 468, in check
    inkscape_found = self.find_inkscape()
  File &quot;/nix/var/nix/builds/nix-87725-1366640819/source/textext/requirements_check.py&quot;, line 388, in find_inkscape
    stdout, stderr = defaults.call_command([executable, &quot;--version&quot;])
                     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/builds/nix-87725-1366640819/source/textext/requirements_check.py&quot;, line 114, in call_command
    raise subprocess.CalledProcessError(p.returncode,command)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/i21gq4ac7ibmc1nfd8spfkvivwlsxi35-inkscape-1.4.4/bin/inkscape&#x27;, &#x27;--version&#x27;]&#x27; died with &lt;Signals.SIGABRT: 6&gt;.</pre>

python313Packages.cherrypy-cors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cherrypy_cors
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.13.18, pytest-9.1.1, pluggy-1.7.0
rootdir: /nix/var/nix/builds/nix-87725-1366640799/cherrypy-cors-1.7.0
configfile: pytest.ini
collecting ...
collected 18 items

test_all.py </pre>

python313Packages.ws4py
<pre>    @patch(&#x27;ws4py.manager.select&#x27;)
    def test_timeout_when_no_registered_fds(self, select):
        select.epoll.return_value = FakeEpoll()
        poller = EPollPoller(timeout=0.5)

        a = time.time()
        fd = list(poller.poll())
        b = time.time()
        self.assertEqual(fd, [])

        d = b - a
        if not (0.48 &lt; d &lt; 0.52):
&gt;           self.fail(&quot;Did not wait for the appropriate amount of time: %f&quot; % d)
E           AssertionError: Did not wait for the appropriate amount of time: 0.645119

test/test_manager.py:261: AssertionError
=========================== short test summary info ============================
FAILED test/test_manager.py::WSSelectPollerTest::test_timeout_when_no_registered_fds - AssertionError: Did not wait for the appropriate amount of time: 0.582875
FAILED test/test_manager.py::WSEPollPollerTest::test_timeout_when_no_registered_fds - AssertionError: Did not wait for the appropriate amount of time: 0.645119
======================== 2 failed, 119 passed in 5.45s =========================</pre>

python314Packages.cherrypy-cors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cherrypy_cors
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0
rootdir: /nix/var/nix/builds/nix-87725-1366640787/cherrypy-cors-1.7.0
configfile: pytest.ini
collecting ...
collected 18 items

test_all.py </pre>

python314Packages.ws4py
<pre>    @patch(&#x27;ws4py.manager.select&#x27;)
    def test_timeout_when_no_registered_fds(self, select):
        select.epoll.return_value = FakeEpoll()
        poller = EPollPoller(timeout=0.5)

        a = time.time()
        fd = list(poller.poll())
        b = time.time()
        self.assertEqual(fd, [])

        d = b - a
        if not (0.48 &lt; d &lt; 0.52):
&gt;           self.fail(&quot;Did not wait for the appropriate amount of time: %f&quot; % d)
E           AssertionError: Did not wait for the appropriate amount of time: 0.649950

test/test_manager.py:261: AssertionError
=========================== short test summary info ============================
FAILED test/test_manager.py::WSSelectPollerTest::test_timeout_when_no_registered_fds - AssertionError: Did not wait for the appropriate amount of time: 0.649260
FAILED test/test_manager.py::WSEPollPollerTest::test_timeout_when_no_registered_fds - AssertionError: Did not wait for the appropriate amount of time: 0.649950
======================== 2 failed, 119 passed in 5.58s =========================</pre>
