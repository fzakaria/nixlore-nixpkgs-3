From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: buildImage does not allow '/' in image name
Date: Tue, 09 Feb 2016 21:58:36 +0000
Message-ID: <12902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12902
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make `docker push` to use private registry, docker requires to include registry address in image name, e.g. `name = "docker.example.com/myrepo/myimage";` instead of just `name = "myimage";` in `dockerTools.buildImage`.

Currently, this fails with

```
error: invalid character ‘/’ in name ‘docker.example.com/myrepo/myimage-config.json’
```

/cc @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12902
