From: "ORESoftware" <ORESoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to install systemctl service on nixos
Date: Fri, 04 Oct 2019 22:16:15 +0000
Message-ID: <70437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70437
X-GitHub-Login: ORESoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do this:

```bash

#!/usr/bin/env bash

set -eo pipefail;

cd "$(dirname "$BASH_SOURCE")"

ln -sf "$(pwd)/interos-es-mdb.service" '/etc/systemd/system/interos-es-mdb.service'

systemctl enable interos-es-mdb.service && systemctl start interos-es-mdb.service

```

then I get this error:

> ln: failed to create symbolic link '/etc/systemd/system/interos-es-mdb.service': Read-only file system

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70437
