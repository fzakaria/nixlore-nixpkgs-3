From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: home-assistant-custom-components.spook
Date: Wed, 30 Dec 2026 04:43:47 +0000
Message-ID: <609279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609279
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

```console
$  nix build github:nixos/nixpkgs/8f2ceac62a5b4e2af9e77884015849a2048320be#zwave-js-server
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358967415

### Relevant log output

```console
=================================== FAILURES ===================================
__________________ test_aiohue_is_the_one_home_assistant_runs __________________
[gw1] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14

    def test_aiohue_is_the_one_home_assistant_runs() -> None:
        """Test the aiohue the tests build with is the one Home Assistant's Hue uses.
    
        When Home Assistant moves to another, check the reader against it, then
        pin that one in `pyproject.toml`.
        """
        manifest = json.loads(_COMPONENTS.joinpath("hue", "manifest.json").read_text())
>       assert "aiohue==4.9.3" in manifest["requirements"], (
            "Home Assistant moved to another aiohue: check X-ray's Hue reader "
            "against it, and pin that one."
        )
E       AssertionError: Home Assistant moved to another aiohue: check X-ray's Hue reader against it, and pin that one.
E       assert 'aiohue==4.9.3' in ['aiohue==4.9.5']

tests/xray/links/test_hue.py:414: AssertionError
_______________ test_the_library_is_the_one_home_assistant_runs ________________
[gw1] linux -- Python 3.14.11 /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14

    def test_the_library_is_the_one_home_assistant_runs() -> None:
        """Test the library the tests build with is the one Home Assistant's Z-Wave JS uses.
    
        When Home Assistant moves to another, check the reader against it, then
        pin it in `pyproject.toml`. The daily check against Home Assistant's
        development branch installs the one that branch pins, so the reader is
        tested against it before it ships.
        """
        manifest = json.loads((_COMPONENTS / "zwave_js/manifest.json").read_text())
>       assert (
            f"zwave-js-server-python=={version('zwave-js-server-python')}"
            in manifest["requirements"]
        ), (
            "Home Assistant moved to another zwave-js-server-python: check X-ray's "
            "Z-Wave reader against it, and pin that one."
        )
E       AssertionError: Home Assistant moved to another zwave-js-server-python: check X-ray's Z-Wave reader against it, and pin that one.
E       assert 'zwave-js-server-python==0.76.0' in ['zwave-js-server-python==0.75.0']

tests/xray/links/test_zwave_js.py:1000: AssertionError
...
FAILED tests/xray/links/test_hue.py::test_aiohue_is_the_one_home_assistant_runs - AssertionError: Home Assistant moved to another aiohue: check X-ray's Hue r...
FAILED tests/xray/links/test_zwave_js.py::test_the_library_is_the_one_home_assistant_runs - AssertionError: Home Assistant moved to another zwave-js-server-python: che...
= 2 failed, 46037 passed, 2 skipped, 1 xfailed, 2936 warnings in 929.24s (0:15:29) =
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 27.05 (Axolotl), 27.05.20261213.39b5f66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zrqlzv880454zfk2y2fp704nb85i6gk9-source`



### Notify maintainers

@kkoniuszy  

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609279
