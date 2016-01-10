From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service starts before home directory is mounted
Date: Sun, 10 Jan 2016 02:51:43 +0000
Message-ID: <12281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12281
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use syncthing and I have been noticing for quite a while my private key and cert are sporadically regenerated while the configuration remains intact. Investigating the logs I think I've found out what really happens:
- system boots, /home is empty, disk still not mounted.
- `syncthing.service` is started, syncthing sees home empty, generates a new key-pair and config
- `home.mount` is started, complains with `Directory /home to mount over is not empty, mounting anyway`
- syncthing updates its config as soon as home is mounted but somehow keeps the new key-pair.

How can I fix this? Is there a way to prevent this from happening again to other services as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12281
