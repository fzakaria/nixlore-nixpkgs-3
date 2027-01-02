From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyter-cache, python3Packages.myst-nb: relax flit-core dependency
Date: Sat, 02 Jan 2027 04:03:06 +0000
Message-ID: <610416.c8298391809@nixpkgs.nixlore.dev>
In-Reply-To: <610416@nixpkgs.nixlore.dev>
References: <610416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610416#issuecomment-8298391809
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102040306.RU92lkhE7zx73OgiV51V_4Pt3VjzjNuNtR8qWNHb8BI@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610416`
Commit: `415430fa3be8f4d7af93afcb8670872b7db55895`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.myst-nb
- rocmPackages.rocm-docs-core (rocmPackages_10.rocm-docs-core)

  :white_check_mark: 1 package built:

- python314Packages.jupyter-cache

---

python314Packages.myst-nb
<pre>source root is myst_nb-1.4.0
setting SOURCE_DATE_EPOCH to timestamp 1772486090 of file &quot;myst_nb-1.4.0/tox.ini&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14):
        flit_core&lt;4,&gt;=3.11
                wanted: &lt;4,&gt;=3.11
                found: 4.2.0</pre>

Given that failure I'll fix both in this PR.
