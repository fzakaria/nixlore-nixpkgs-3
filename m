From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support declarative container options in imperative setup
Date: Tue, 06 Sep 2016 10:21:35 +0000
Message-ID: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now impossible to set bind mounts for imperative containers. I don't whether it is by design, or there is no interface to do it imperatively yet. I hope for latter. In that case we can have this container config:

```
{ config, pkgs, lib, ...}:
{
   services.postgresql.enable = true;
   services.postgresql.dataDir = "/media/db";
   deployment.container.bindMounts = [{ "/media/db" = { hostPath = "/media/db"; isReadOnly = false; }; }];
   deployment.container.privateNetwork = true;
}
```

Main use case is to improve usability of container deployments in NixOps. Another usecase it to simplify solution for problem in https://github.com/NixOS/nixpkgs/pull/17365 (if I understood the problem correctly).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18355
