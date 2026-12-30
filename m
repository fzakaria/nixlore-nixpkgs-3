From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.granian: 2.8.8 -> 3.0.0
Date: Wed, 30 Dec 2026 01:25:54 +0000
Message-ID: <609207.c8206060177@nixpkgs.nixlore.dev>
In-Reply-To: <609207@nixpkgs.nixlore.dev>
References: <609207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609207#issuecomment-8206060177
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609207`
Commit: `4f311186f54f690daf2a44d97b74f96c3f304d63`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python314Packages.pyreqwest
- python314Packages.prowlpy
- tests.home-assistant-components.prowl
- python314Packages.reflex
- glitchtip

  ✅ 8 packages built:

- granian (python314Packages.granian)
- python314Packages.httpunk
- python315Packages.granian
- python314Packages.punkreq
- python315Packages.httpunk
- python315Packages.punkreq
- weblate
- paperless-ngx

---

python314Packages.pyreqwest
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pyreqwest
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_examples.py -k not\ \(test_assert_called_exact_count_failure\)\ and\ not\ \(test_assert_called_regex_matchers_display\) -vvv
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:9: in &lt;module&gt;
    from .servers.echo_body_parts_server import EchoBodyPartsServer
tests/servers/echo_body_parts_server.py:8: in &lt;module&gt;
    from .server import receive_all
tests/servers/server.py:16: in &lt;module&gt;
    from granian.server.embed import Server as GranianServer
E   ImportError: cannot import name &#x27;Server&#x27; from &#x27;granian.server.embed&#x27; (/nix/store/im7h6y5fsq0s3i3m3zk3yr388120sva2-python3.14-granian-3.0.0/lib/python3.14/site-packages/granian/server/embed/__init__.py). Did you mean: &#x27;server&#x27;?</pre>
