From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django: don't wrap binary files twice
Date: Wed, 11 Sep 2019 07:57:23 +0000
Message-ID: <68486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68486
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The bin directory of Django version `1.8`, `1.11` and `2.1` contains the `django-admin` command wrapped twice:

```
/nix/store/bhyg18ljfyjvjs9gs3yns0nidlj9ni4f-python3.7-Django-1.11.23/bin
├── django-admin
├── django-admin.py
├── .django-admin.py-wrapped
├── ..django-admin.py-wrapped-wrapped
├── .django-admin-wrapped
└── ..django-admin-wrapped-wrapped
```

This change removes the second wrapper and only keeps the wrapping done by `buildPythonPackage`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68486
base-commit: f7571a06af9f14a908dfa433153d59dc1909e675
