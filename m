From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container can't run on redhat7: Unit not found.
Date: Fri, 03 Jan 2020 10:34:55 +0000
Message-ID: <76870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76870
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
i want to run nixos service module on redhat7, so i install nixos-container for it.
i can create it and show-ip for it, it fail with following information when i start it.
```
Failed to start container@foo.service: Unit not found.
/home/op/.nix-profile/bin/nixos-container: failed to start container
```

**To Reproduce**
```
[root@my-200 ~]# nixos-container create foo --config '
  services.openssh.enable = true;
  users.users.root.openssh.authorizedKeys.keys = ["ssh-dss AAAAB3N…"];
'
host IP is 10.233.1.1, container IP is 10.233.1.2

[root@my-200 ~]# nixos-container show-ip foo
10.233.1.2

[root@my-200 ~]# nixos-container start foo
Failed to start container@foo.service: Unit not found.
/home/op/.nix-profile/bin/nixos-container: failed to start container

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76870
