From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scotch: 7.0.12 -> 7.0.19, fix passthru.tests
Date: Thu, 31 Dec 2026 11:06:46 +0000
Message-ID: <609699.c8252229152@nixpkgs.nixlore.dev>
In-Reply-To: <609699@nixpkgs.nixlore.dev>
References: <609699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609699#issuecomment-8252229152
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remaining failures are unrelated, exists in hydra, and/or are already taken care of in other open PRs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609699`
Commit: `5331e84462597d3f89ae6e66ba3937bd9a4c6752`

---
### `x86_64-linux`

  ❌ 15 packages failed to build:

- ezminc
- python314Packages.itk
- python314Packages.fenics-dolfinx
- python314Packages.firedrake
- python314Packages.mayavi
- python314Packages.ngff-zarr
- python314Packages.python-csxcad
- python314Packages.multiscale-spatial-image
- python315Packages.dicom2nifti
- python315Packages.itk
- python315Packages.slepc4py
- python315Packages.petsc4py
- python315Packages.petsctools
- vtk_9_6
- python315Packages.python-csxcad

  ✅ 121 packages built:

- dartsim
- bonmin
- aligator
- dolfinx
- elmerfem
- f3d
- crocoddyl
- freecad
- getdp
- csxcad
- casadi
- ipopt
- howdy
- itk (itk_5)
- itk_5_2
- ants
- appcsxcad
- haskellPackages.casadi-bindings-internal
- mirtk
- mmg
- linux-enable-ir-emitter
- mumps
- mumps-mpi
- mrtrix
- cloudcompare
- gdcm
- octavePackages.dicom
- openfoam-unwrapped
- openems
- openturns
- exhibit
- openfoam
- elastix
- pagmo2
- optiland
- paraview
- pcl
- otb
- parmmg
- petsc
- precice
- pflotran
- c3d
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.cyipopt
- python314Packages.aerosandbox
- python314Packages.dartsim
- mim-solvers
- python314Packages.dicom2nifti
- ndcurves
- python314Packages.example-robot-data
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.emerge
- librelane
- python314Packages.gdcm
- or-tools
- python314Packages.medvol
- python314Packages.medpy
- openroad
- bambuddy
- python314Packages.gstools
- python314Packages.napari-nifti
- python314Packages.mim-solvers
- python314Packages.opencv4Full
- python314Packages.openturns
- python314Packages.optiland
- python314Packages.emmiai-noether
- python314Packages.f3d
- python314Packages.petsctools
- python314Packages.pinocchio
- python314Packages.petsc4py
- python314Packages.pyotb
- python314Packages.pyprecice
- python314Packages.antspyx
- python314Packages.pygmo
- python314Packages.pyradiomics
- python314Packages.simpleitk
- python314Packages.slepc4py
- pinocchio
- python314Packages.pyvista
- python314Packages.tsid
- python314Packages.vtk
- python315Packages.cyipopt
- python315Packages.casadi
- python314Packages.ndcurves
- python315Packages.gdcm
- python315Packages.example-robot-data
- python315Packages.dartsim
- python315Packages.medvol
- python314Packages.ortools
- python315Packages.napari-nifti
- python315Packages.medpy
- python314Packages.neuralfoil
- python315Packages.pinocchio
- python315Packages.simpleitk
- python314Packages.pykrige
- python315Packages.pyotb
- qcsxcad
- rtabmap
- scipopt-gcg
- scotch
- simpleitk
- scipopt-scip
- slepc
- python314Packages.torchio
- scipopt-ug
- tsid
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt6
- python314Packages.slothy
- python315Packages.tsid
- python315Packages.f3d
- slothy
- toppra
- python315Packages.ndcurves
- therion

---

Error logs: `x86_64-linux`

ezminc
<pre>  Found package configuration file:

    /nix/store/x2wc1q0bzil1h6ny1pyglh96v086sws8-hdf5-cpp-2.3.0-dev/lib/cmake/hdf5/hdf5-config.cmake

  but it set HDF5_FOUND to FALSE so package &quot;HDF5&quot; is considered to be NOT
  FOUND.  Reason given by package:

  hdf5::h5diff already exists and does not refer to h5diff.  Another project
  (possibly CMake&#x27;s own FindHDF5 module) has claimed a name in the hdf5::
  namespace.

Call Stack (most recent call first):
  /nix/store/zc5wz2w8bh1rxvnf3m94iiyxzzs2snq0-itk-5.2.1/lib/cmake/ITK-5.2/ITKModuleAPI.cmake:76 (include)
  /nix/store/zc5wz2w8bh1rxvnf3m94iiyxzzs2snq0-itk-5.2.1/lib/cmake/ITK-5.2/ITKModuleAPI.cmake:31 (itk_module_load)
  /nix/store/zc5wz2w8bh1rxvnf3m94iiyxzzs2snq0-itk-5.2.1/lib/cmake/ITK-5.2/ITKModuleAPI.cmake:129 (_itk_module_config_recurse)
  /nix/store/zc5wz2w8bh1rxvnf3m94iiyxzzs2snq0-itk-5.2.1/lib/cmake/ITK-5.2/ITKConfig.cmake:85 (itk_module_config)
  CMakeLists.txt:22 (FIND_PACKAGE)

-- Configuring incomplete, errors occurred!</pre>

python314Packages.fenics-dolfinx
<pre>FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.none-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.interval] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[float32-GhostMode.shared_facet-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.interval] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.none-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.interval] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.triangle] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.quadrilateral] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.tetrahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
FAILED unit/fem/test_assembler.py::test_vertex_integral_rank_1[complex64-GhostMode.shared_facet-CellType.hexahedron] - TypeError: absolute tolerance for a scalar value must be an int, float or D...
===== 44 failed, 3046 passed, 90 skipped, 27 xfailed in 613.89s (0:10:13) ======</pre>

python314Packages.firedrake
<pre>E   ImportError: /nix/store/pz0grscfxzgpnl5649n2bwf39k8fnqs2-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/cython/supermeshimpl.cpython-314-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.07s
ERROR: found no collectors for /nix/store/pz0grscfxzgpnl5649n2bwf39k8fnqs2-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/pz0grscfxzgpnl5649n2bwf39k8fnqs2-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/pz0grscfxzgpnl5649n2bwf39k8fnqs2-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pz0grscfxzgpnl5649n2bwf39k8fnqs2-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python314Packages.mayavi
<pre>Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/lh1vrz386fnr5a1qiqh83rq4llgqhm12-python3.14-mayavi-4.9.0/bin/tvtk_doc&#x27;...
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/lh1vrz386fnr5a1qiqh83rq4llgqhm12-python3.14-mayavi-4.9.0/bin/mayavi2&#x27;...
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

python314Packages.python-csxcad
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
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for python-csxcad
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python315Packages.dicom2nifti
<pre>                                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E               AttributeError: &#x27;SourceFileLoader&#x27; object has no attribute &#x27;load_module&#x27;. Did you mean &#x27;.exec_module&#x27; instead of &#x27;.load_module&#x27;?

tests/test_script_dicom2nifti.py:143: AttributeError
=============================== warnings summary ===============================
../../nix/store/dgwfy6w7w64r6ib6wz56jmyigpm0g7v3-python3.15-pydicom-3.0.2/lib/python3.15/site-packages/pydicom/pixels/utils.py:4
  /nix/store/dgwfy6w7w64r6ib6wz56jmyigpm0g7v3-python3.15-pydicom-3.0.2/lib/python3.15/site-packages/pydicom/pixels/utils.py:4: DeprecationWarning: &#x27;collections.abc.ByteString&#x27; is deprecated and slated for removal in Python 3.17
    from collections.abc import Iterable, Iterator, ByteString

tests/test_siemens.py::TestConversionSiemens::test_is_classic_4d
tests/test_siemens.py::TestConversionSiemens::test_is_mosaic
  /build/source/dicom2nifti/convert_siemens.py:285: RuntimeWarning: invalid value encountered in divide
    current_direction = current_direction / numpy.linalg.norm(current_direction)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_compression_function - AttributeError: &#x27;SourceFileLoader&#x27; object has no attribute &#x27;load_module&#x27;. D...
FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_multiframe_option - AttributeError: &#x27;SourceFileLoader&#x27; object has no attribute &#x27;load_module&#x27;. D...
FAILED tests/test_script_dicom2nifti.py::TestConversionDicom::test_reorientation_function - AttributeError: &#x27;SourceFileLoader&#x27; object has no attribute &#x27;load_module&#x27;. D...
====== 3 failed, 42 passed, 1 skipped, 18 deselected, 3 warnings in 3.45s ======</pre>

python315Packages.petsc4py
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/src/binding/petsc4py/test/test_mat_py.py&quot;, line 325, in setUp
    self.assertEqual(getrefcount(context), 3)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 2 != 3

======================================================================
FAIL: testZeroEntries (test_mat_py.TestScaledIdentity.testZeroEntries)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/src/binding/petsc4py/test/test_mat_py.py&quot;, line 325, in setUp
    self.assertEqual(getrefcount(context), 3)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 2 != 3

----------------------------------------------------------------------
Ran 6456 tests in 17.401s

FAILED (failures=49)</pre>

vtk_9_6
<pre>[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_truth_table.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_var_multi_time.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_var.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_name.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_names.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_put_variable_param.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_threadsafe.c.o
/build/VTK-9.6.2/ThirdParty/exodusII/vtkexodusII/src/ex_threadsafe.c:9:9: warning: &#x27;_GNU_SOURCE&#x27; redefined
    9 | #define _GNU_SOURCE
      |         ^~~~~~~~~~~
&lt;command-line&gt;: note: this is the location of the previous definition
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_update.c.o
[  6%] Building C object ThirdParty/exodusII/vtkexodusII/CMakeFiles/exodusII.dir/src/ex_utils.c.o
/build/VTK-9.6.2/ThirdParty/exodusII/vtkexodusII/src/ex_utils.c:14:9: warning: &#x27;_GNU_SOURCE&#x27; redefined
   14 | #define _GNU_SOURCE
      |         ^~~~~~~~~~~
&lt;command-line&gt;: note: this is the location of the previous definition
[  6%] Linking C shared library ../../../lib/libvtkexodusII.so
[  6%] Built target exodusII
make: *** [Makefile:136: all] Error 2</pre>
