From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 2.32.0 -> 2.36.0
Date: Wed, 30 Dec 2026 04:13:57 +0000
Message-ID: <607940.c8209577259@nixpkgs.nixlore.dev>
In-Reply-To: <607940@nixpkgs.nixlore.dev>
References: <607940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607940#issuecomment-8209577259
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607940`
Commit: `0d1b03fefcf82bbb18825f9e0838099c5188fd1c`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- conan

---

conan
<pre>test/integration/remote/test_local_recipes_index.py::TestPythonRequires::test_install
  /nix/store/mj7xxwbmniq8gyqf03lfzw9p0mp59774-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1392: PytestRemovedIn10Warning: Class-scoped fixtures defined as instance methods are deprecated.
  Instance attributes set in the &#x27;c3i_pyrequires_folder&#x27; fixture will NOT be visible to test methods,
  as each test gets a new instance while the fixture runs only once per class.
  Use a @classmethod decorator below @pytest.fixture and set attributes on cls instead.
  See https://docs.pytest.org/en/stable/deprecations.html#class-scoped-fixture-as-instance-method
    fixturefunc = resolve_fixture_function(fixturedef, request)

test/integration/remote/test_local_recipes_index.py::TestUserChannel::test_user_channel_requirement
  /nix/store/mj7xxwbmniq8gyqf03lfzw9p0mp59774-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/fixtures.py:1392: PytestRemovedIn10Warning: Class-scoped fixtures defined as instance methods are deprecated.
  Instance attributes set in the &#x27;c3i_user_channel_folder&#x27; fixture will NOT be visible to test methods,
  as each test gets a new instance while the fixture runs only once per class.
  Use a @classmethod decorator below @pytest.fixture and set attributes on cls instead.
  See https://docs.pytest.org/en/stable/deprecations.html#class-scoped-fixture-as-instance-method
    fixturefunc = resolve_fixture_function(fixturedef, request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/functional/tools/test_apple_tools.py::test_fix_shared_install_name_prefix - Failed: Required &#x27;cmake&#x27; tool version &#x27;Any&#x27; is not available
=========== 6013 passed, 153 skipped, 7 warnings, 1 error in 29.56s ============</pre>
