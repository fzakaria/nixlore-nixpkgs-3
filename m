From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Fri, 18 Dec 2026 06:23:49 +0000
Message-ID: <560364.c7832251576@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#issuecomment-7832251576
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560364`
Commit: `f6c8d82b854015691c12bacf060e5f82cf018c6a`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python313Packages.mcap
- python314Packages.mcap-protobuf-support
- python314Packages.mcap
- python313Packages.mcap-protobuf-support

---

Error logs: `x86_64-linux`

python313Packages.mcap
<pre>      item.funcargs = None  # type: ignore[attr-defined]
      ^^^^^^^^^^^^^
  OSError: [Errno 9] Bad file descriptor

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/test_reader.py::test_explicit_time_range_bounds[SeekingReader]
tests/test_reader.py::test_explicit_time_range_bounds[NonSeekingReader]
  /build/source/python/mcap/tests/test_reader.py:168: DeprecationWarning: start_time is deprecated; use starting_at (inclusive) or starting_after (exclusive) instead
    return sum(1 for _ in reader.iter_messages(**kwargs))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================= 113 passed, 4 warnings in 0.21s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestcachePhase&quot;}
Running phase: pytestRemoveBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestRemoveBytecodePhase&quot;}</pre>

python314Packages.mcap-protobuf-support
<pre>cachedir: .pytest_cache
rootdir: /build/source/python/mcap-protobuf-support
configfile: pyproject.toml
collected 8 items

tests/test_decoder.py::test_protobuf_decoder PASSED                      [ 12%]
tests/test_decoder.py::test_with_disordered_file_descriptors PASSED      [ 25%]
tests/test_decoder.py::test_decode_twice PASSED                          [ 37%]
tests/test_writer.py::test_write_one PASSED                              [ 50%]
tests/test_writer.py::test_write_wrong_schema PASSED                     [ 62%]
tests/test_writer.py::test_write_metadata PASSED                         [ 75%]
tests/test_writer.py::test_write_attachment PASSED                       [ 87%]
tests/test_writer.py::test_write_custom_profile PASSED                   [100%]

============================== 8 passed in 0.04s ===============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestcachePhase&quot;}
Running phase: pytestRemoveBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestRemoveBytecodePhase&quot;}</pre>

python314Packages.mcap
<pre>    File &quot;/nix/store/cm4248xb5la4y4vmz5bb808g3plgnjdv-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/runner.py&quot;, line 150, in runtestprotocol
      item.funcargs = None  # type: ignore[attr-defined]
      ^^^^^^^^^^^^^
  OSError: [Errno 9] Bad file descriptor

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/test_reader.py::test_explicit_time_range_bounds[SeekingReader]
tests/test_reader.py::test_explicit_time_range_bounds[NonSeekingReader]
  /build/source/python/mcap/tests/test_reader.py:168: DeprecationWarning: start_time is deprecated; use starting_at (inclusive) or starting_after (exclusive) instead
    return sum(1 for _ in reader.iter_messages(**kwargs))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
======================= 113 passed, 4 warnings in 0.22s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestcachePhase&quot;}
Running phase: pytestRemoveBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestRemoveBytecodePhase&quot;}</pre>
