From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.leanprover.lean4: 0.0.240 -> 0.0.246
Date: Tue, 15 Dec 2026 22:11:59 +0000
Message-ID: <592187.r6361157277@nixpkgs.nixlore.dev>
In-Reply-To: <592187@nixpkgs.nixlore.dev>
References: <592187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592187#pullrequestreview-6361157277
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- Release Notes:
  - https://github.com/leanprover/vscode-lean4/releases/tag/v0.0.246
  - https://github.com/leanprover/vscode-lean4/releases/tag/v0.0.244
  - https://github.com/leanprover/vscode-lean4/releases/tag/v0.0.242
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```shell
  nix-build -A vscode-extensions.leanprover.lean4 https://github.com/r-ryantm/nixpkgs/archive/55ef334e2911c8915823e1eb5173ff11bd1ad1a6.tar.gz
  ```
- The extension runs (tested inside VSCode).
  ```nix
  (pkgs.vscode-with-extensions.override {
    vscodeExtensions = [
      pkgs.vscode-extensions.leanprover.lean4
    ];
  })
  ```
https://github.com/user-attachments/assets/15b41405-8eaa-469b-bf4e-a68b7c193561

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
