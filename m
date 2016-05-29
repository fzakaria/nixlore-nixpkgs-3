From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim fails to enable syntax highlighting as non-root user
Date: Sun, 29 May 2016 14:54:56 +0000
Message-ID: <15805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15805
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you try to enable syntax highlighting (`syntax on`) in neovim as a _non-root_ user, it fails with the following error message:

```
Error detected while processing "/nix/store/xq1gr3ja50cy5mss95515vxv5srb50fg-neovim-0.1.3/share/nvim/runtime/syntax/syntax.vim":
line   42:
E216: No such group or event: filetypedetect BufRead
```
### Steps to reproduce

Execute `:syntax on` as non-root user in neovim.
## Technical details
- System: 16.09.git.0b7e6deM (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09.git.0b7e6deM"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15805
