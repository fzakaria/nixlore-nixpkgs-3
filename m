From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.policy-sentry: 0.16.0 -> 0.17.0
Date: Mon, 14 Dec 2026 22:07:13 +0000
Message-ID: <602471.c7715489150@nixpkgs.nixlore.dev>
In-Reply-To: <602471@nixpkgs.nixlore.dev>
References: <602471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602471#issuecomment-7715489150
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602471`
Commit: `351df86f7d4f698b4a4d5b065162ca685181a481`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- checkov

  ❌ 2 packages failed to build:

- python314Packages.cloudsplaining
- python313Packages.cloudsplaining

  ✅ 2 packages built:

- python314Packages.policy-sentry
- python313Packages.policy-sentry

---

python314Packages.cloudsplaining
<pre>        )
E       AssertionError: Lists differ: [] != [&#x27;cloudwatch:PutMetricData&#x27;]
E
E       Second list contains 1 additional elements.
E       First extra element 0:
E       &#x27;cloudwatch:PutMetricData&#x27;
E
E       - []
E       + [&#x27;cloudwatch:PutMetricData&#x27;]

test/scanning/test_policy_document.py:316: AssertionError
=============================== warnings summary ===============================
test/shared/test_exclusion_output.py::ExclusionOutputRoutingTestCase::test_cli_invocation_does_not_leak_output_state
  /build/source/test/shared/test_exclusion_output.py:66: DeprecationWarning: &#x27;isolated_filesystem&#x27; is deprecated and will be removed in Click 9.0. Use &#x27;tempfile.TemporaryDirectory&#x27; or pytest&#x27;s &#x27;tmp_path&#x27; fixture with absolute paths instead.
    with runner.isolated_filesystem():

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/scanning/test_policy_document.py::TestPolicyDocument::test_condition_is_a_restricted_action - AssertionError: Lists differ: [] != [&#x27;cloudwatch:PutMetricData&#x27;]
============ 1 failed, 127 passed, 2 deselected, 1 warning in 5.67s ============</pre>

python313Packages.cloudsplaining
<pre>        )
E       AssertionError: Lists differ: [] != [&#x27;cloudwatch:PutMetricData&#x27;]
E
E       Second list contains 1 additional elements.
E       First extra element 0:
E       &#x27;cloudwatch:PutMetricData&#x27;
E
E       - []
E       + [&#x27;cloudwatch:PutMetricData&#x27;]

test/scanning/test_policy_document.py:316: AssertionError
=============================== warnings summary ===============================
test/shared/test_exclusion_output.py::ExclusionOutputRoutingTestCase::test_cli_invocation_does_not_leak_output_state
  /build/source/test/shared/test_exclusion_output.py:66: DeprecationWarning: &#x27;isolated_filesystem&#x27; is deprecated and will be removed in Click 9.0. Use &#x27;tempfile.TemporaryDirectory&#x27; or pytest&#x27;s &#x27;tmp_path&#x27; fixture with absolute paths instead.
    with runner.isolated_filesystem():

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/scanning/test_policy_document.py::TestPolicyDocument::test_condition_is_a_restricted_action - AssertionError: Lists differ: [] != [&#x27;cloudwatch:PutMetricData&#x27;]
============ 1 failed, 127 passed, 2 deselected, 1 warning in 5.23s ============</pre>
