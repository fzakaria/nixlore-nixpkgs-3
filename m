From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/antigravity-hub: init
Date: Mon, 21 Dec 2026 21:29:40 +0000
Message-ID: <599644.c7927204680@nixpkgs.nixlore.dev>
In-Reply-To: <599644@nixpkgs.nixlore.dev>
References: <599644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599644#issuecomment-7927204680
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is missing a convenient way to declare global context, like https://mynixos.com/home-manager/option/programs.antigravity-cli.context

One thing that I do with global context is to let the agent know it's on a Nix system:
```markdown
# Nix Awareness & On-Demand Tool Execution

This system uses the **Nix package manager**. Any software, CLI tool, or runtime can be executed on-the-fly via Nix without requiring root access, pre-installation, or traditional package managers (do **not** use `apt`, `brew`, `pacman`, `pip install --user`, or `npm install -g`).

## How to Run Tools

- **Single binary (`nix run` executes the package's main binary directly—do NOT repeat the binary name after `--`):**

```bash
nix run nixpkgs#<package> -- <arguments>
```

- **Multi-binary suite or multiple packages together:**

```bash
nix shell nixpkgs#<pkg1> nixpkgs#<pkg2> -c <command> <arguments>
```

- **Unfree licenses (if evaluation fails due to an unfree license):**

```bash
NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#<package> -- <arguments>
```

## Guidelines for Missing Commands

1. If a command fails with `command not found`, **do not give up or ask the user to install it**.
2. Try `nix run nixpkgs#<command> -- <args>` first.
3. If `nixpkgs` has no attribute matching the binary name, find the right package before retrying:
```bash
nix-locate --top-level bin/<command>   # if nix-index is installed
nix search nixpkgs ^<command>$         # fallback search
```
4. Common patterns & ecosystem bootstrappers:
   - **Python (stdlib):** `nix run nixpkgs#python3 -- -c "..."`
       - **Python (with PyPI packages):** `nix run nixpkgs#uv -- run --with <pkg> script.py`
   - **Node / npx (keep `node` on `PATH`):** `nix shell nixpkgs#nodejs -c npx <pkg> <args>`
   - **JSON parsing:** `nix run nixpkgs#jq -- '.' <file>`
   - **Ripgrep:** `nix run nixpkgs#ripgrep -- <pattern>`
   - **Binutils (`strings`, `readelf`, `nm`):** `nix shell nixpkgs#binutils-unwrapped -c strings <file>`
```
