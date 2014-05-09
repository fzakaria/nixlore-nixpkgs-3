From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Force umask 022 when creating containers
Date: Fri, 09 May 2014 10:43:58 +0000
Message-ID: <2585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2585
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When creating nixos-containers with umask 077, files get created with the wrong permissions, and services such as dbus don't work because they probably can't read certain files:

```
[FAILED] Failed to start Login Service.
```

Like for nixos activation, the creation of nixos containers should force umask 022.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2585
