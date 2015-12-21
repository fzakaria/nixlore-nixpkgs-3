From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Improve slurm service configuration
Date: Mon, 21 Dec 2015 18:19:38 +0000
Message-ID: <11870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11870
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current way `slurm` is configured, I cannot run user-space commands (such as `sinfo`) without having to specify where the slurm conf file is (it is not enough to specify it for the services).

I see 3 options so solve this:
— Always have slum read its configuration in `/etc/slurm.conf` (and maintain the config file with `environment.etc."slurm.conf"` I guess)
— Have the default environment define `SLURM_CONF` as a system-wide config (the only place I can think of is `/etc/profile` but I do not see a conviniant way to do it since it is produced in a `bash` related derivation)
— Generate in the store a folder containing the configuration and use as `sysconfigdir` when building `slurm` (but a new configuration implies a now folder to store it, and therefore a new derivation instanciation for slurm it-self)

In this PR, I opted for the 3rd option, but it will necessarily induce compilation for all final users when they will try to configure slurm. If another option should be preferred, please let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11870
base-commit: 230c468eb68424584a80ed8d79b6190bfaf0a1b6
