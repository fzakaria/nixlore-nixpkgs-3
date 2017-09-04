From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tigervnc references /usr/bin/ssh for launching tunnel
Date: Mon, 04 Sep 2017 23:14:07 +0000
Message-ID: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The tigerVNC vnc client can tunnel over ssh, but does so defaulting to /usr/bin/ssh as the path to the ssh client


### Steps to reproduce

    tigervnc -via user@host localhost:0

Will display `sh: /usr/bin/ssh: No such file or directory`

## Technical details

* System: NixOS 17.03.1775.56da88a298 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version:17.03.1775.56da88a298
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29003
