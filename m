From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Fri, 30 Nov 2018 12:28:10 +0000
Message-ID: <48049.c443189305@nixpkgs.nixlore.dev>
In-Reply-To: <48049@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#issuecomment-443189305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I downgraded roundcube to 1.2.2 with that module, created a container with it inside, then reverted the downgrade. Due to the current flakyness of declarative containers and reload not working properly, I had to restart the container. On bootup, `roundcube-setup.service` performed migrations:

```
-- Logs begin at Fri 2018-11-30 12:15:36 UTC. --
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: What version are you upgrading from? Type '?' if you don't know.
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: WARNING: Mimetype to file extension mapping doesn't work properly!
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: Please check the 'mime_types' config option and run this script again.
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: Executing database schema update.
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: Updating database schema (2016081200)... [OK]
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: Updating database schema (2016100900)... [OK]
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: Updating database schema (2016112200)... [OK]
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: This instance of Roundcube is up-to-date.
Nov 30 12:23:27 roundcube pcbwh312xsm6gnxlwijq2f82s42amlwa-unit-script-roundcube-setup-start[577]: Have fun!
Nov 30 12:23:27 roundcube systemd[1]: Started roundcube-setup.service.
```
