From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Duplicati service user
Date: Mon, 16 Jul 2018 14:48:38 +0000
Message-ID: <43615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43615
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the duplicati service runs with it's own user. As a backup program, it makes it quite useless to backup other user's data.

There seems to be some traction to implement a multi-users duplicati server. In the meanwhile, duplicati should run as a user service (systemd --user)

If the current behavior _is_ the intended behavior, this should be aded to the documentation of the duplicati service. Something like
```
Duplicati runs as it's own user. It will only be able to backup world-readable files.
```

Another option is to allow changing the user that runs the service, or run it as root (may no be such a perfect idea either...)

/cc @nyanloutre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43615
