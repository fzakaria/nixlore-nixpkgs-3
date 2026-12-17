From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zxing-cpp: add gst-plugins-bad and prison to passthru.tests
Date: Thu, 17 Dec 2026 19:38:25 +0000
Message-ID: <603900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603900
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217193825.OsA4TP4HSwdNQm5mNJIRQ4lo3qZfjbAsA4e6Vilngk0@z>

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.

x86_64-linux
~~~console
$ nix-build -A zxing-cpp.tests --keep-going --no-out-link
/nix/store/9i7820qla6j0xg2gr6j5lcaa1c4sbwhi-gst-plugins-bad-1.28.9
/nix/store/a6f62kmw3y3ic6v807263144v6ja3mdn-prison-6.33.0
/nix/store/6832syaksikwrpz5s8vlygvqj79pmgs0-python3.14-zxing-cpp-3.1.1
~~~

aarch64-darwin
~~~console
$ nix-instantiate -A zxing-cpp.tests --argstr system aarch64-darwin
error: Refusing to evaluate package 'prison-6.33.0' in pkgs/kde/frameworks/prison/default.nix:9 because it is not available on the requested hostPlatform:
hostPlatform.system = "aarch64-darwin"
~~~

Assisted-by: OpenAI Codex (GPT-6.3-Astra)

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603900
base-commit: 46f1b0dc34533cb69adfb2add509a1189f02047c
