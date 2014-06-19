From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker: update to 1.0.0
Date: Thu, 19 Jun 2014 09:31:36 +0000
Message-ID: <3015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3015
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need systemd support you have to apply this patch http://pastebin.com/nU7fBPrd and add 

```
    docker = overrideDerivation pkgs.docker (p: {
      patches = [ ./docker_systemd.patch ];
    });
```

to your `~/.nixpkgs/config.nix`. Wil be upstream in next release :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3015
base-commit: 1b635150b5a6411a194460d7bb7ab4203f63c0a5
