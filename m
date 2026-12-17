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

I pushed some [upstream changes](https://github.com/ArchiveBox/ArchiveBox/compare/36f2712ac70bb5e05c43f3af4214f7b866e8375c...52b7f7c69c786b5f5afaac8f562c9ab5e460475d) to ArchiveBox:dev to make packaging it with Nix easier. **Effectively no patches are needed within `archivebox`, `abx-dl`, or `abx-plugins` anymore.** The only patches that remain are for 3rd party stuff.

- [`uv_build>=0.11.11,<0.12.0` → `uv_build>=0.11.11,<0.14.0`](https://github.com/ArchiveBox/abxbus/commit/aa25cb26b53dc3929f36b802f7b7cbe1ff54d15e)
- [`npm` / `package.json#bin` / `/nix/store`](https://github.com/ArchiveBox/abxpkg/commit/9daba4bc386db578696773a671590ed3bf9eadb8)
- [`*_BINARY` > `PATH`](https://github.com/ArchiveBox/abxpkg/commit/4b44c9e8c713f418cce55a63cb5c946beb0ef9d0) · [`load_required_binary_from_config`](https://github.com/ArchiveBox/abx-plugins/commit/9b58e9f536fc3ea6e3cef9cfb9def797912ea50a) · [`NODE_BINARY` / `PATH=""`](https://github.com/ArchiveBox/abx-plugins/commit/533f3c79de7254fc02175bd73109ae613edac43a)
- [`archivebox version --binaries=GIT_BINARY`](https://github.com/ArchiveBox/ArchiveBox/commit/c38aef4aef5c79a81e689d09de92c2e34c7f5bcd)
- [`abx-dl` 1.14.30 · Python hooks](https://github.com/ArchiveBox/abx-dl/commit/e1602f98fac61a7bde575b27731feafbac4682d4) · [HTTP + watchdog workers](https://github.com/ArchiveBox/ArchiveBox/commit/52b7f7c69c786b5f5afaac8f562c9ab5e460475d)
- [`abx-plugins` @ `9757d4c` · `CHROME_BINARY` → `env,puppeteer`](https://github.com/ArchiveBox/abx-plugins/commit/9757d4c14c187e421afdc9ba15beba76116850eb)

I also tested it e2e on arm64 darwin and amd64 linux

`nixpkgs-unstable@898d20eb` + #523852 (`e8b5d73f`) + `local Nix packaging changes`
[`archivebox 0.9.80rc188 @ b9f90adc8`](https://github.com/ArchiveBox/ArchiveBox/commit/b9f90adc8d0a0693c6d7d5f3d7ee9cad9695da5e) · `sonic-server` · `liteparse` · `opencode`
`aarch64-darwin` · `x86_64-linux` (OrbStack, emulated)

https://github.com/user-attachments/assets/190ee578-5567-4f74-84c9-58b3bd1e14c8

https://github.com/user-attachments/assets/95e43723-b621-490e-bd03-70435638b32f

https://github.com/user-attachments/assets/1f5b76c0-4452-4452-afa5-d6e9cb4d8449

Assisted-by: OpenAI Codex (GPT-6)
