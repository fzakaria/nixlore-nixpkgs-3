From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A mechanism to run containers on different "channels" from their hosts
Date: Sun, 19 Apr 2015 17:31:08 +0000
Message-ID: <7467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7467
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [the container documentation](http://nixos.org/nixos/manual/ch-containers.html#sec-declarative-containers), we say:

> The declarative approach implies that containers get upgraded along with your host system when you run nixos-rebuild, which is often not what you want. By contrast, in the imperative approach, containers are configured and updated independently from the host system.

It seems like we could reduce the pain around the "often not what you want" part by allowing the container spec to state what environment nixpkgs it wants to run against. I don't know the best mechanism for how to specify that, but it I could imagine saying that I want to point one container against nixos-unstable while its host runs on nixos-14.12, or vice-versa.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7467
