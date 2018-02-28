From: "bengcooper" <bengcooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitlab: Reply by email
Date: Wed, 28 Feb 2018 14:58:46 +0000
Message-ID: <36125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36125
X-GitHub-Login: bengcooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In order to enable [Reply by email](https://docs.gitlab.com/ce/administration/reply_by_email.html) in GitLab you need to edit the Procfile or the systemd service, which I don't think is currently possible.

The output of `gitlab-rake gitlab:incoming_email:check` is:

```
Checking Reply by email ...

IMAP server credentials are correct? ... yes
Init.d configured correctly? ... no
  Try fixing it:
  Enable mail_room in the init.d configuration.
  For more information see:
  doc/administration/reply_by_email.md
  Please fix the error above and rerun the checks.
```

### Steps to reproduce

- Install GitLab service
- Run `gitlab-rake gitlab:incoming_email:check` as root

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.60, NixOS, 18.03pre124926.e5d9d61d652 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124926.e5d9d61d652"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36125
