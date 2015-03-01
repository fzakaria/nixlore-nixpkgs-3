From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker: fails because no /var/run/docker.sock
Date: Sun, 01 Mar 2015 16:18:49 +0000
Message-ID: <6616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6616
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this one:

``` bash
$ nix-env -iA nixpkgs.docker
installing ‘docker-1.4.1’
building path(s) ‘/nix/store/bcrdv9sqsby0x3y4z2m5dp5y3yhhwz1z-user-environment’
created 147 symlinks in user environment
$ docker pull diet/docker-chromium
FATA[0000] Post http:///var/run/docker.sock/v1.16/images/create?fromImage=diet%2Fdocker-chromium%3Alatest: dial unix /var/run/docker.sock: no such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6616
