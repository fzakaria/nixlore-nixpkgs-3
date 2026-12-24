From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trimesh: 5.2.2 -> 5.2.6
Date: Thu, 24 Dec 2026 16:27:21 +0000
Message-ID: <606963.c8039455433@nixpkgs.nixlore.dev>
In-Reply-To: <606963@nixpkgs.nixlore.dev>
References: <606963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606963#issuecomment-8039455433
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606963 --extra-nixpkgs-config '{  }'`
Commit: `753d1ec23c7ee515d5e9491d31ec7388853bfa2a`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python314Packages.emmiai-noether
- rayforge
- python314Packages.brax
- python314Packages.evosax

  ✅ 13 packages built:

- python314Packages.manifold3d
- bambuddy
- python314Packages.fslpy
- inkscape-extensions.inkstitch
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
- python314Packages.alphashape
- python315Packages.trimesh
- python315Packages.yourdfpy
- python314Packages.mjviser
- python314Packages.pyrender
- python314Packages.mujoco-mjx

---

python314Packages.emmiai-noether
<pre>
tests/unit/noether/modeling/test_geometric_performance.py:104
  /build/source/tests/unit/noether/modeling/test_geometric_performance.py:104: PytestUnknownMarkWarning: Unknown pytest.mark.benchmark - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.benchmark(group=&quot;knn&quot;)

tests/unit/noether/modeling/modules/layers/test_rope_frequency.py::test_3d
tests/unit/noether/modeling/modules/test_rope.py::test_rope_standalone[real]
  /build/source/src/noether/modeling/modules/layers/rope_frequency.py:28: UserWarning: RopeFrequency implementation changed from real to complex because it is always faster, up to 70% for small models with low batch sizes. Consider setting implementation=&#x27;complex&#x27; for improved speed.
    warnings.warn(

tests/unit/noether/training/test_base_trainer.py::TestMaxUpdatesTrainingLoop::test_stops_at_exact_max_updates_mid_epoch
tests/unit/noether/training/test_base_trainer.py::TestMaxUpdatesTrainingLoop::test_stops_at_exact_max_updates_epoch_aligned
  /build/source/src/noether/training/trainers/base.py:517: UserWarning: Batch contains additional keys {&#x27;index&#x27;} or is missing keys: set()
    warnings.warn(f&quot;Batch contains additional keys {additional_keys} or is missing keys: {missing_keys}&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/noether/core/configs/test_hyperparameters.py::TestHyperparameters::test_save_resolved - yaml.constructor.ConstructorError: could not determine a constructor for th...
FAILED tests/unit/noether/core/initializers/test_checkpoint.py::test_get_model_state_dict - TypeError: iteration over a 0-d tensor
=== 2 failed, 1300 passed, 24 skipped, 181 deselected, 21 warnings in 16.55s ===</pre>
