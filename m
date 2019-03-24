From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefoxPackages.tor-browser: 8.0.6 -> 8.0.8
Date: Sun, 24 Mar 2019 18:46:30 +0000
Message-ID: <58213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58213
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- firefoxPackages.tor-browser: 8.0.6 -> 8.0.8

- firefoxPackages.tor-browser: carry over more configureFlags from upstream

  These are taken from `tor-browser-build.git` repository.

- tor-browser-bundle: inherit meta

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - Updated (3):
    - firefoxPackages.tor-browser
    - firefoxPackages.tor-browser-7-5
    - tor-browser-bundle
- On aarch64-linux:
  - New (1):
    - tor-browser-bundle
  - Updated (2):
    - firefoxPackages.tor-browser
    - firefoxPackages.tor-browser-7-5
- On x86_64-darwin:
  - Updated (2):
    - firefoxPackages.tor-browser
    - firefoxPackages.tor-browser-7-5

/cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58213
base-commit: 149f580412bb6c3ce526e1232bcbf31fcd797489
