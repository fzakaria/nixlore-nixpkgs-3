From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [bug]datadog v5: custom checks not idempotent
Date: Thu, 02 Aug 2018 15:27:59 +0000
Message-ID: <44362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44362
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When writing a custom check, and running it at least once a pyc file is generated. After a redeployment, these generated files linger around and are used by Datadog resulting in the compiled file corresponding to an old file being used, breaking idempotency. 

## Relevant actions to take
Check that datadog v6 won't have this problem.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.57, NixOS, 18.03.git.18401b9 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44362
