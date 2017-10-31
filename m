From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix some but not all errors in owncloud
Date: Tue, 31 Oct 2017 17:43:28 +0000
Message-ID: <31048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31048
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `owncloud` webapp has some issues. I fixed the following:

* Don't set timezone when it's null

* Don't create the postgres role because the postgresqsl service
  already does that.

* Fix documentation

* Add a test suite

The test-suite reports the following errors:
```
$ nix-build nixos/release.nix -A tests.owncloud
...
web# [   11.172532] postgresql-start[764]: ERROR:  column "appid" of relation "oc_appconfig_f75b475f3aa09" already exists
web# [   11.173599] postgresql-start[764]: STATEMENT:  ALTER TABLE oc_appconfig_f75b475f3aa09 ADD "appid" VARCHAR(32) DEFAULT '' NOT NULL
web# [   11.222334] sudo[976]:     root : TTY=unknown ; PWD=/ ; USER=postgres ; COMMAND=/nix/store/x8mdyv8yd78l62wd6y45lvdkfhc5amch-postgresql-9.6.5/bin/psql -h /tmp -U postgres -d owncloud -Atw -c INSERT INTO groups (gid) values('admin');
web#        INSERT INTO users (uid,password)
web#          values('owncloud','e5e9fa1ba31ecd1ae84f75caaa474f3a663f05f4');
web#        INSERT INTO group_user (gid,uid)
web#          values('admin','owncloud');
web# [   11.227043] sudo[976]: pam_unix(sudo:session): session opened for user postgres by (uid=0)
web# [   11.247347] postgresql-start[764]: ERROR:  relation "groups" does not exist at character 13
web# [   11.248355] postgresql-start[764]: STATEMENT:  INSERT INTO groups (gid) values('admin');
web# [   11.249197] postgresql-start[764]: 	       INSERT INTO users (uid,password)
web# [   11.249967] postgresql-start[764]: 	         values('owncloud','e5e9fa1ba31ecd1ae84f75caaa474f3a663f05f4');
web# [   11.250855] postgresql-start[764]: 	       INSERT INTO group_user (gid,uid)
web# [   11.252286] postgresql-start[764]: 	         values('admin','owncloud');
web# [   11.253953] httpd-pre-start[927]: ERROR:  relation "groups" does not exist
web# [   11.255216] httpd-pre-start[927]: LINE 1: INSERT INTO groups (gid) values('admin');
```
I'm not using this module and I don't have munch interest in debugging this further.

@matejc @aborsu could you help out?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31048
base-commit: 4b49e21f8658e86a1cf4929de56541f3a4ab2e9d
