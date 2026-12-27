From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybugz: fix build
Date: Sun, 27 Dec 2026 00:45:57 +0000
Message-ID: <607752.c8107822085@nixpkgs.nixlore.dev>
In-Reply-To: <607752@nixpkgs.nixlore.dev>
References: <607752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607752#issuecomment-8107822085
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607752 --tests`
Commit: `149fbc81ac959c06f4c8d8257bec2ada4ee656be`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pybugz

---

pybugz
<pre>patching script interpreter paths in /nix/store/bq8s4c959l0b1mahz7gkfy9349y351p0-pybugz-0.15
stripping (with command strip and flags -S -p) in /nix/store/bq8s4c959l0b1mahz7gkfy9349y351p0-pybugz-0.15/lib /nix/store/bq8s4c959l0b1mahz7gkfy9349y351p0-pybugz-0.15/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/bq8s4c959l0b1mahz7gkfy9349y351p0-pybugz-0.15/bin/bugz&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: bugz
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;pybugz&#x27; derivation has version &#x27;0.15&#x27; but .dist-info/METADATA specifies version &#x27;0.14&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
