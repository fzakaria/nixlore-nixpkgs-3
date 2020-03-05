From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using docker-containers with multiple containers on the same image results in parallel redundant pulls
Date: Thu, 05 Mar 2020 10:24:27 +0000
Message-ID: <81814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81814
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if you use `docker-containers` and set multiple container services to the same image. If that image doesn't exist in the local image list, they all end up pulling that image all at the same time. This congests the bandwidth and results in wasted time.

I have a suggestion which is to extend the option `dependsOn` attribute to also include other systemd services.

That way you could make running the containers all wait on a systemd service that pulls in the relevant image once.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/docker-containers.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81814
