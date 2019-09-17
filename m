From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab module unsafe path transition after upgrade to 19.09
Date: Tue, 17 Sep 2019 15:49:07 +0000
Message-ID: <68972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68972
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I set up GitLab in December 2019 with NixOS 18.09. I recently upgraded to 19.09 and am getting "unsafe path transition" warnings/errors.

My statePath: `services.gitlab.statePath = "/var/www/gitlab"`;
When I run `nixos-rebuild switch` to update GitLab or `systemd-tmpfiles --create`, I get these warnings/erros:
```
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/config.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/tmp.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/tmp.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/custom_hooks.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/custom_hooks.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/custom_hooks.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/shared.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/shared.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/shared.
Detected unsafe path transition /var/www → /var/www/gitlab during canonicalization of /var/www/gitlab/home/.ssh/authorized_keys.
```

They have been there before #68696.
They are probably caused by #64550, more specifically 783c2f61066ff25718df39f4b5d4ef1193ed86d9.

The GitLab folders mentioned are directories with the correct owner `gitlab:gitlab`.
They seem to have wrong permissions though. For example, my `custom_hooks` has chmod 771 but according to the new tmpfiles configuration it should have 700.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable GitLab module from 18.09 and set it up
2. Keep the state directory and upgrade to 19.09 beta

**Expected behavior**
The permissions should be changed with the upgrade to 19.09 or the steps necessary to upgrade should be documented.

**Screenshots**


**Additional context**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.57, NixOS, 19.09.git.0448140 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta91.48910f06cad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gitlab
```

cc @globin @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68972
