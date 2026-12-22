From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mousam: package broken
Date: Tue, 22 Dec 2026 20:27:12 +0000
Message-ID: <606118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606118
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

The app does not work at all. I also can't find the config folder or file anywhere in the home folder.

### Steps to reproduce

Launch the app

### Minimal reproducer
```nix

```
### Expected behaviour

App should work

### Screenshots

https://github.com/user-attachments/assets/c662cf3d-0dd8-40c6-b86d-1069a096e4b0

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/q5f5y3hyh9vkm3bx3yk3kh1a5xz5sl2b-mousam-2.0.2/share/mousam/mousam/mousam.py", line 249, in _render_weather_grid
    curr_cond = CurrentCondition()
  File "/nix/store/q5f5y3hyh9vkm3bx3yk3kh1a5xz5sl2b-mousam-2.0.2/share/mousam/mousam/UI_CurrentCond.py", line 19, in __init__
    self.paint_ui()
    ~~~~~~~~~~~~~^^
  File "/nix/store/q5f5y3hyh9vkm3bx3yk3kh1a5xz5sl2b-mousam-2.0.2/share/mousam/mousam/UI_CurrentCond.py", line 74, in paint_ui
    city_list_json = JsonProcessor.str_list_to_json(settings.added_cities)
  File "/nix/store/q5f5y3hyh9vkm3bx3yk3kh1a5xz5sl2b-mousam-2.0.2/share/mousam/mousam/CORE_Helpers.py", line 62, in str_list_to_json
    return [json.loads(item) for item in data]
            ~~~~~~~~~~^^^^^^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/json/__init__.py", line 352, in loads
    return _default_decoder.decode(s)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/json/decoder.py", line 345, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
               ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/json/decoder.py", line 363, in raw_decode
    raise JSONDecodeError("Expecting value", s, err.value) from None
json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 26.11 (Zokor), 26.11.2936.d33083e70a19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11"`
 - nixpkgs: `/nix/store/hb5z3q8kr5yz1j4vjyc6y4w04c8icq3n-nixos-26.11/nixos`

### Notify maintainers

@Aleksanaa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606118
