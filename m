From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gogs: allow git operations over ssh
Date: Thu, 29 Mar 2018 19:22:27 +0000
Message-ID: <38065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38065
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `ROOT_PATH` set, `gogs serv` tries to open logs in writing in its store directory. This blocks cloning or pushing over ssh, and results in a gogs internal error.

I've tested the workaround on 18.03 with 
```nix
{
  service.gogs.extraConfig = ''
    [log]
    ROOT_PATH = /var/lib/gogs/log
  '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38065
base-commit: cef9812b934d0d8de64d6e547a3385af9fe9ef9f
