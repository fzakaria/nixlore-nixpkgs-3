From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.scheduling.fcron broken in 17.03
Date: Tue, 11 Apr 2017 03:13:55 +0000
Message-ID: <24814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24814
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading to NixOS 17.03, I've found a small issue in the running of fcron.  Jobs don't run if crontabs existed during a restart of fcron.  This is due to ownership of the generated files in the fcron spool (should be root not fcron).  This is due to the ownership change in the systemd unit in the fcron module.  This permission change needs to be restricted to `/var/spool/fcron/*.orig`.  I've verified this by changing the ownership of the appropriate files (those not ending in orig) to `root:root` and fcron loads the jobs upon start.

### Steps to reproduce

1. Use NixOS 17.03
2. Enable fcron (services.scheduling.fcron.enable = true)
3. Use fcrontab -e to create a crontab
4. Restart fcron (systemctl restart fcron)
5. Check that the jobs are not scheduled to run (fcrondyn -x ls)

journalctl contains the following statements:

```
Apr 10 21:37:57 elijah.laptops.alunduil.com fcron[6281]: Non-new file alunduil owned by someone else than root
```

## Technical details

* System: 17.03.928.69d9061908 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.928.69d9061908

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24814
