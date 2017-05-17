From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ansible: Module maven_artifact.py missing dependency
Date: Wed, 17 May 2017 21:21:57 +0000
Message-ID: <25869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25869
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using `maven_artifact` in an ansible playbook results leads to the following error:
```
An exception occurred during task execution. To see the full traceback, use -vvv. The error was: ImportError: No module named lxml
fatal: [*** -> localhost]: FAILED! => {"changed": false, "failed": true, "module_stderr": "Traceback (most recent call last):\n  File \"/tmp/ansible_3H5i_j/ansible_module_maven_artifact.py\", line 24, in <module>\n    from lxml import etree\nImportError: No module named lxml\n", "module_stdout": "", "msg": "MODULE FAILURE"}
```
### Steps to reproduce
* Install `ansible` (`nix-env -iA nixpkgs.python27Packages.ansible`)
* Set up a playbook.yml that uses `maven_artifact`
* `ansible-playbook playbook.yml`

## Technical details

* System: 17.03.981.a7ebf59aa7 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.981.a7ebf59aa7
* Sandboxing enabled: false

## Debugging info

Disclaimer: I'm not familiar with Python, so I may get some details wrong.

What I found out so far:
* Manually installing `lxml` via Nix and adding the corresponding directory in the `/nix/store/` to `PYTHONPATH` remedies the problem on my machine.
* Adding the `lxml` as `propagatedBuildInput` to ansible does *not* solve the problem. It is added to the preamble of the wrapped binaries, but the problem still persists. Apparently, `ansible`'s module loading mechanism requires the dependencies on the `PYTHONPATH`, which is empty.
* According to [the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.md#buildpythonpackage-parameters), there exists a parameter `pythonPath` for `buildPythonPackage`: "List of packages to be added into `$PYTHONPATH`". However, adding `lxml` to `pythonPath` (which is, by the way, deprecated according to the comment in [pkgs/development/interpreters/python/mk-python-derivation.nix#L27](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L27) also has no effect. The reason for this seems to be that support for setting `PYTHONPATH` was dropped altogether with 01624e1ac29ee0854cb63d0c1efb6d791c1441d4, so the docs seem to be outdated.
* At this point, I see two possibilities for remedying this problem:
    1. Either also patch the (non-executable) modules with [`patchPythonScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh#L28) without wrapping them. (I haven't tried this, so I can't confirm this would work).
    2. Or revert [the removal of the `PYTHONPATH` environment variable](https://github.com/NixOS/nixpkgs/commit/01624e1ac29ee0854cb63d0c1efb6d791c1441d4#diff-e1e656cf1aa6c9bc5c1c08edb3e97f98L50) from the wrapper script. The following patch works on my machine:

        ```diff
        diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
        index 55998bc5b4..81009f41be 100644
        --- a/pkgs/development/interpreters/python/wrap.sh
        +++ b/pkgs/development/interpreters/python/wrap.sh
        @@ -65,6 +65,7 @@ wrapPythonProgramsIn() {
                        # above. The script will set PYTHONPATH and PATH variables.!
                        # (see pkgs/build-support/setup-hooks/make-wrapper.sh)
                        local -a wrap_args=("$f"
        +                                 --prefix PYTHONPATH ':' "$program_PYTHONPATH"
                                          --prefix PATH ':' "$program_PATH")

                        # Add any additional arguments provided by makeWrapperArgs
        diff --git a/pkgs/development/python-modules/ansible/2.2.nix b/pkgs/development/python-modules/ansible/2.2.nix
        index d62c1e7482..2235f3cfa6 100644
        --- a/pkgs/development/python-modules/ansible/2.2.nix
        +++ b/pkgs/development/python-modules/ansible/2.2.nix
        @@ -10,6 +10,7 @@
        , six
        , netaddr
        , dns
        +, lxml
        , windowsSupport ? false
        , pywinrm ? null
        }:
        @@ -49,6 +50,8 @@ in buildPythonPackage rec {
          propagatedBuildInputs = [ pycrypto paramiko jinja pyyaml httplib2
            boto six netaddr dns ] ++ lib.optional windowsSupport pywinrm;

        +  pythonPath = [ lxml ];
        +
          meta = {
            homepage = "http://www.ansible.com";
            description = "A simple automation tool";
        ```
        (I have no idea what the original rationale behind this change was, and I have no idea of the implications of such a step. Maybe it would also be sufficient to add support for setting the `PYTHONPATH` in certain cases, while being the new patching mechanism the default one).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25869
