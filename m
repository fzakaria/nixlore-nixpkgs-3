From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab (and few others) use nix store to keep passwords
Date: Fri, 23 Sep 2016 15:46:17 +0000
Message-ID: <18881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18881
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far as I understand, all of those settings
https://github.com/NixOS/nixpkgs/blob/e330807e1fbd05828f5b905e9c356b803b04302e/nixos/modules/services/misc/gitlab.nix#L335 end up in nix store.
### Steps to reproduce
1. Enable gitlab service in /etc/nixos/configuration.nix (`services.gitlab.enable=true`)
2. Fill missing values to keep gitlab happy

```
    services.gitlab.databasePassword = "qqq";
    services.gitlab.secrets.secret ="Xxx";
    services.gitlab.secrets.otp ="Xxx";
    services.gitlab.secrets.db ="Xxx";

```
1. cry

Should we have clear way to handle that?
Personally for own services I use paths to files with secrets (deployed usually with nixops, so it integrates nicely).

Should choose some clear way to define secrets like that and update the docs?
## Technical details
- System: since 2014
- Nix version: not relevant
- Nixpkgs version: since 2014

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18881
