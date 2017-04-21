From: "aeph6Ee0" <aeph6Ee0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Declarative_systemd-nspawn_container_service_(Debian)_fails?= =?utf-8?q?_to_build_with_error:_attribute_=E2=80=98instances=E2=80=99_mis?= =?utf-8?q?sing?=
Date: Fri, 21 Apr 2017 23:45:35 +0000
Message-ID: <25097.c296329432@nixpkgs.nixlore.dev>
In-Reply-To: <25097@nixpkgs.nixlore.dev>
References: <25097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25097#issuecomment-296329432
X-GitHub-Login: aeph6Ee0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch seems to work:
No error during building and a service file (symlink!) is being created (`/etc/systemd/nspawn/myDebian`).
Starting the container via `systemctl start systemd-nspawn@myDebian.service` also works.

---

What's not working is to start the container service at boot:
```bash
$ systemctl enable systemd-nspawn@myDebian.service
Failed to enable unit: Refusing to operate on linked unit file systemd-nspawn@myDebian.service
```
Maybe there should be a Nix option that would set the required symlink (like for nixos-containers):
```
systemd.nspawn.<name>.autoStart = true;
```
