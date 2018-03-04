From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab fails to start after 2682ba6 "update rubygems version" on 17.09
Date: Sun, 04 Mar 2018 19:36:17 +0000
Message-ID: <36306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36306
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
GitLab failed to start for me after an update.
The error text in `journalctl -u gitlab` is
`Bundler::GemNotFound: Could not find abstract_type-0.0.7 in any of the sources`
Bisecting nixpkgs pointed at d09e425 (2682ba6), so paging @manveru and @zimbatm.

Sorry if I don't follow proper reporting etiquette, I don't know how things work in nixos, gitlab or ruby but I'd be happy to respond in 24 hours and improve.

### Steps to reproduce

Enable GitLab service on nixpkgs after d09e425 (2682ba6). My relevant config part:

    services.gitlab = {
      enable = true;
      databasePassword = "<REDACTED>";
      https = true;
      host = "<REDACTED>";
      port = 443;
      secrets = { db = "<REDACTED>"; secret = <REDACTED>"; otp = <REDACTED>"; jws = "<REDACTED>"; };
    }

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.git.d09e425 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3109.48a76ca6f57"`
 - nixpkgs: `/home/monk/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36306
