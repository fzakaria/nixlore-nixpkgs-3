From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yolink-api: 0.6.6 -> 0.7.2
Date: Thu, 17 Dec 2026 08:05:42 +0000
Message-ID: <603544.c7799475258@nixpkgs.nixlore.dev>
In-Reply-To: <603544@nixpkgs.nixlore.dev>
References: <603544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603544#issuecomment-7799475258
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603544`
Commit: `b39456e42c607f8ef560f818c7d31c6135db8e7b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.yolink

  ✅ 2 packages built:

- python313Packages.yolink-api
- python314Packages.yolink-api

---

tests.home-assistant-components.yolink
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/yolink --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/yolink/conftest.py&#x27;.
tests/components/yolink/conftest.py:9: in &lt;module&gt;
    from yolink.home_manager import YoLinkHome
E   ModuleNotFoundError: No module named &#x27;yolink.home_manager&#x27;</pre>
