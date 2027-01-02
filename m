From: "thomasPeelmanUCLL" <thomasPeelmanUCLL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: add OpenSSL 3 to the wrapper library path
Date: Sat, 02 Jan 2027 15:54:21 +0000
Message-ID: <610664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610664
X-GitHub-Login: thomasPeelmanUCLL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #602843.

VS Code 1.150's Copilot agent host ships a prebuilt `copilot-runtime` executable that requires OpenSSL 3. The existing patchelf fix only covers `runtime.node`, so `copilot-runtime` still fails to find `libssl.so.3` and `libcrypto.so.3`.

This adds OpenSSL 3 to the VS Code wrapper's `LD_LIBRARY_PATH`, matching the environment override that was confirmed to make the Copilot model list load.

Tested locally on NixOS by launching VS Code with OpenSSL 3 on `LD_LIBRARY_PATH`; Copilot models load successfully. Not built with `nixpkgs-review`.

AI disclosure: prepared with AI assistance and reviewed/tested manually by the reporter.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610664
base-commit: c0f907c355f2492c7a6c1828f54b582a9a16f7d3
