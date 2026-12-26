From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tables: fix Blosc2 filter buffer size
Date: Sat, 26 Dec 2026 19:04:31 +0000
Message-ID: <607424.c8100924990@nixpkgs.nixlore.dev>
In-Reply-To: <607424@nixpkgs.nixlore.dev>
References: <607424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607424#issuecomment-8100924990
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607424 --checkout commit`
Commit: `0e956204c895564bda3fae70c072da526e8f0bdb`

---
### `x86_64-linux`

  ❌ 13 packages failed to build:

- crewai (python314Packages.crewai)
- python314Packages.mdtraj
- kirocrew
- python314Packages.mlcroissant
- python314Packages.mayavi
- hindsight-api-slim
- markitdown-mcp
- python314Packages.stytra
- python314Packages.tensorflow-datasets
- python314Packages.dm-sonnet
- python314Packages.clu
- unstructured-api
- alpaca

  ✅ 25 packages built:

- python314Packages.apptools
- aclpubcheck
- python314Packages.deepdish
- pandera
- python314Packages.envisage
- python314Packages.flammkuchen
- python314Packages.h5io
- cgt-calc
- python314Packages.layoutparser
- python314Packages.mne
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyseries
- python314Packages.tables
- python314Packages.unstructured-inference
- markitdown (python314Packages.markitdown)
- tocpdf
- smbcrawler
- python314Packages.meshtastic
- contact
- meshtastic
- adscan
- convertx

---

Error logs: `x86_64-linux`

python314Packages.mdtraj
<pre>FAILED test_trajectory.py::test_read_write[dtr-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_read_write[dcd-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_read_write[gro-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_iterload[lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_read_write[pdb-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_read_write[pdb.gz-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_save_load[lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_force_overwrite[lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_trajectory.py::test_iterload[nc] - IndexError: index exceeds dimension bounds
FAILED test_trajectory.py::test_unitcell[lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_mdconvert.py::test_pairwise[from-xtc] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_mdconvert.py::test_pairwise[from-netcdf] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_trajectory.py::test_read_write[xyz-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
FAILED test_mdconvert.py::test_pairwise[from-dcd] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_mdconvert.py::test_pairwise[from-trr] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_mdconvert.py::test_pairwise[from-nc] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_mdconvert.py::test_pairwise[from-pdb] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_mdconvert.py::test_pairwise[from-h5] - subprocess.CalledProcessError: Command &#x27;[&#x27;mdconvert&#x27;, &#x27;/build/pytest-of-nix...
FAILED test_mdconvert.py::test_pairwise[from-lh5] - TypeError: objects of type ``StringArray`` are not supported in this contex...
==== 30 failed, 914 passed, 103 skipped, 61 xfailed, 124 warnings in 19.94s ====</pre>

kirocrew
<pre>
        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
Successfully built kirocrew-0.12.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kirocrew-0.12.2...OK
Repacking wheel as ./kirocrew-0.12.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kirocrew-0.12.2-py3-none-any.whl
  - multidict&lt;7,&gt;=6.0 not satisfied by version 7.2.1</pre>

python314Packages.mayavi
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/gkvd0w7k9cb1byip2a0m405g8ahzfhwh-python3.14-mayavi-4.9.0/bin/tvtk_doc&#x27;...
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/gkvd0w7k9cb1byip2a0m405g8ahzfhwh-python3.14-mayavi-4.9.0/bin/mayavi2&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mayavi
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;mayavi&#x27; derivation has version &#x27;4.9.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

markitdown-mcp
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: markitdown_mcp
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;markitdown-mcp&#x27; derivation has version &#x27;0.1.8&#x27; but .dist-info/METADATA specifies version &#x27;0.0.1a7&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
