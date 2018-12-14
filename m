From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab does not pass gitlab:check
Date: Fri, 14 Dec 2018 03:38:20 +0000
Message-ID: <51982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51982
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The NixOS GitLab service does not pass GitLab's `gitlab:check` application check rule. This rule must pass to receive support from GitLab.

### Steps to reproduce

Run:
```
nix run nixpkgs.gitlab -c sudo -u gitlab  gitlab-rake gitlab:check SANITIZE=true
```

A number of failures will be reported. These include:

* Numerous issues of the form:
```
3/2 ... wrong or missing hooks
  Try fixing it:
  sudo -u gitlab -H /nix/store/qx227lr5gya6f79v85fpbn2n98kqj2ah-gitlab-shell-8.4.1/bin/create-hooks /var/gitlab/state/repositories
  Check the hooks_path in config/gitlab.yml
  Check your gitlab-shell installation
  For more information see:
  doc/install/installation.md in section "GitLab Shell"
  Please fix the error above and rerun the checks.
```
Running the indicated command does not fix the issue.
* This:
```
Uploads directory tmp has correct permissions? ... no
  Try fixing it:
  sudo chown -R gitlab /var/gitlab/state/uploads
  sudo find /var/gitlab/state/uploads -type f -exec chmod 0644 {} \;
  sudo find /var/gitlab/state/uploads -type d -not -path /var/gitlab/state/uploads -exec chmod 0700 {} \;
  For more information see:
  doc/install/installation.md in section "GitLab"
  Please fix the error above and rerun the checks.
Init script exists? ... no
  Try fixing it:
  Install the init script
  For more information see:
  doc/install/installation.md in section "Install Init Script"
  Please fix the error above and rerun the checks.
Init script up-to-date? ... can't check because of previous errors
```
* `Redis version >= 2.8.0? ... no`
* `Ruby version >= 2.3.5 ? ... no`

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.14.76, NixOS, 19.03pre162412.6449501902c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162412.6449501902c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51982
