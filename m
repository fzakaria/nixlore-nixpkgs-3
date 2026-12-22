From: "lanovets" <lanovets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] donsetch: init at 5.7.17
Date: Tue, 22 Dec 2026 11:09:38 +0000
Message-ID: <605953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605953
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222110938.wGnUlkof8J648pU5hMMFIPAsb9HM1sragEwiiJSi98M@z>

Adds `donsetch` 5.7.17, a local Rust CLI/MCP server for web search, fetch, crawl and screenshots for AI agents.

Built from source with Nixpkgs `pdfium` and `onnxruntime`; a small `build.rs` patch enables Linux shared PDFium, and the only prebuilt binary input is the `rusty_v8` release archive. Updates use `nix-update-script` followed by `update.sh`, which refreshes the pinned `rusty_v8` version and archive/binding hashes from the new `Cargo.lock`.

AI assistance: package definition and patch prepared with OpenCode (DeepSeek V4.1 Flash), with technical review from Hy4 Flash; I reviewed and tested the result. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic smoke test of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605953
base-commit: fc3aacb53b9ead1d783a4b6a462533ef28d1e8c0
