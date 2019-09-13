From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab module permission denied after upgrade
Date: Fri, 13 Sep 2019 18:26:52 +0000
Message-ID: <68696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68696
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
#66274 breaks existing GitLab installations.
In a 19.03 GitLab installation, in the state directory…
  * `/gitlab_shell_secret` is owned by root and writable by only root
  * `/config/secrets.yml` and `/config/database.yml` are linked to the nix store

The new startup script from #66274 attempts to write all of these files, but has insufficient permissions because it is running as `gitlab` and the two ymls are read only.

In order to upgrade, you have to:
* `chown gitlab:gitlab /gitlab_shell_secret`
* `rm /config/database.yml`
* `rm /config/secrets.yml`

This change should be backwards compatible or the migration path should be documented.

cc @talyz @flokli 

Great work by the way, my store does not have any secrets anymore :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68696
