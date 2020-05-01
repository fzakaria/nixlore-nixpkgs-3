From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [enhancement] docker-containers module: add wanted-by option
Date: Fri, 01 May 2020 15:00:00 +0000
Message-ID: <86481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86481
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It would be great if the submodule for the docker-containers module would have a wanted-by option which sets the wanted-by option of the corresponding systemd service.

The default of this option should be set to `[ "multi-user.target" ]` to maintain the current behavior as the new default behavior.

**To Reproduce**
Define a docker-container with a wantedBy option:

```
docker-containers = {
  myContainer = {
    image = "debian";
    wantedBy = [];
  };
};
```

**Expected behavior**
The above example should create a systemd service, which is not enabled.

**Additional context**
This would be useful to me, as I like to define services, which I can start when I need them, but don't auto start. For example a automatic text correction server a text editor can connect to via a TCP Port.

**Notify maintainers**
@benley 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: virtualisation/docker-containers
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86481
