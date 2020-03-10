From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: changing part of a declarative container restarts the whole container
Date: Tue, 10 Mar 2020 03:49:40 +0000
Message-ID: <82217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82217
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
changing parts of a declarative container should only restart the parts affected by the change

**To Reproduce**
Steps to reproduce the behavior:
1. create a declarative container with a systemd service
2. make a change to the service and `nixos-rebuild switch`
3. the entire container is stopped and restarted as part of the activation

**Expected behavior**
i expect the container to behave like the host system, restarting only the changed systemd unit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82217
