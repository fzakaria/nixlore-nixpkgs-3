From: "pirate" <pirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archivebox: init module and package (re-init?)
Date: Thu, 17 Dec 2026 08:15:44 +0000
Message-ID: <523852.c7799714150@nixpkgs.nixlore.dev>
In-Reply-To: <523852@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852#issuecomment-7799714150
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217081544.nZmFb9a8RazPH95AKRSQeUGjUTaB0fQbnDV-ouRdNws@z>

I pushed some [upstream changes](https://github.com/ArchiveBox/ArchiveBox/compare/36f2712ac70bb5e05c43f3af4214f7b866e8375c...4662d79025e6de272f87dc2b0021cddebbc0fe7e) to ArchiveBox:dev to make packaging it with Nix easier.

**Proposed final diff for #523852**

- `archivebox` 0.9.73 → [`0.9.80rc225` @ `4662d790`](https://github.com/ArchiveBox/ArchiveBox/commit/4662d79025e6de272f87dc2b0021cddebbc0fe7e) · updated `abx-dl`, `abx-plugins`, `abxpkg`, `abxbus`
- `archivebox`, `abx-dl`, `abx-plugins` → unpatched upstream sources
- Nix `*_BINARY` overrides + `postlight-parser` wrapper → normal dependency discovery via `PATH`
- `services.archivebox.settings` → ArchiveBox defaults (Sonic), no forced `ripgrep`
- [#603641](https://github.com/NixOS/nixpkgs/pull/603641) → `abxbus-js`, `mercury-parser`, `papers-dl`, `podcast-archiver`, `sharepoint-to-text`

**Upstream changes**

- [`uv_build>=0.11.11,<0.12.0` → `uv_build>=0.11.11,<0.14.0`](https://github.com/ArchiveBox/abxbus/commit/aa25cb26b53dc3929f36b802f7b7cbe1ff54d15e)
- [`npm` / `package.json#bin` / `/nix/store`](https://github.com/ArchiveBox/abxpkg/commit/9daba4bc386db578696773a671590ed3bf9eadb8)
- [`*_BINARY` > `PATH`](https://github.com/ArchiveBox/abxpkg/commit/4b44c9e8c713f418cce55a63cb5c946beb0ef9d0) · [`load_required_binary_from_config`](https://github.com/ArchiveBox/abx-plugins/commit/9b58e9f536fc3ea6e3cef9cfb9def797912ea50a) · [`NODE_BINARY` / `PATH=""`](https://github.com/ArchiveBox/abx-plugins/commit/533f3c79de7254fc02175bd73109ae613edac43a)
- [`archivebox version --binaries=GIT_BINARY`](https://github.com/ArchiveBox/ArchiveBox/commit/c38aef4aef5c79a81e689d09de92c2e34c7f5bcd)
- [`abx-dl` 1.14.30 · Python hooks](https://github.com/ArchiveBox/abx-dl/commit/e1602f98fac61a7bde575b27731feafbac4682d4) · [HTTP + watchdog workers](https://github.com/ArchiveBox/ArchiveBox/commit/52b7f7c69c786b5f5afaac8f562c9ab5e460475d)
- [`abx-plugins` @ `9757d4c` · `CHROME_BINARY` → `env,puppeteer`](https://github.com/ArchiveBox/abx-plugins/commit/9757d4c14c187e421afdc9ba15beba76116850eb)
- [`abxpkg` · `PATH` → `lib/node_modules`](https://github.com/ArchiveBox/abxpkg/commit/d26e05f70218b2df962813f9308b7ef449675371) · [`mercury-parser` · `package.json`](https://github.com/ArchiveBox/abx-plugins/commit/9b316cbdee0b0fc7ea666f75bf7b5bea6fc1a258)

**I also tested it e2e on arm64 darwin and amd64 linux**

[`archivebox 0.9.80rc225 @ 4662d7902`](https://github.com/ArchiveBox/ArchiveBox/commit/4662d79025e6de272f87dc2b0021cddebbc0fe7e) · `sonic-server` · `liteparse` · `opencode`
`nixpkgs-unstable@898d20eb` + #523852 (`e8b5d73f`) + [combined diff tested with rc225 (`5c747726`)](https://github.com/pirate/nixpkgs/compare/e8b5d73f0cb6719a63158ca28f103d47dc7b7767...5c7477267f9b879274b5d1e5ba98b18e326195e5) · [`archivebox-test @ 7505e1a3`](https://github.com/pirate/nixpkgs/tree/7505e1a3cd48928f783a233917e8082cf86dc2f0)
`aarch64-darwin` · `x86_64-linux` (OrbStack, emulated)

`x86_64-linux` · `archivebox version` · `env`
```sh
export NODE_PATH=/nix/store/n5hnd5lp1fy6plp82bhzaald1drl2v50-archivebox-tools/lib/node_modules
export AUTOSUMMARY_ENABLED=True
export AUTOTAG_ENABLED=True
export MEGA_ENABLED=True
export OPENCODE_ENABLED=True
export OPENDATALOADER_ENABLED=True
export OPENTIMESTAMPS_ENABLED=True
export SEARCH_BACKEND_SQLITE_ENABLED=True
export SEARCH_BACKEND_WORD2VEC_ENABLED=True
export TLSNOTARY_ENABLED=True
export COLUMNS=290
archivebox version
```
![version](https://raw.githubusercontent.com/pirate/nixpkgs/c8a0f5d8ec051a23120f40d9d7cc4598e9267145/version.png)

![capture](https://raw.githubusercontent.com/pirate/nixpkgs/c8a0f5d8ec051a23120f40d9d7cc4598e9267145/pdf.png)

![sonic](https://raw.githubusercontent.com/pirate/nixpkgs/c8a0f5d8ec051a23120f40d9d7cc4598e9267145/sonic.png)

Assisted-by: OpenAI Codex (GPT-6)
