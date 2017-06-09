From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Fri, 09 Jun 2017 15:18:16 +0000
Message-ID: <25426.c307417609@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-307417609
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We tested your pull request with the vSphere cloud provider and stumbled onto a small issue.
For the vSphere volume to work, the kubelet needs to exec mkfs, which it can't with your config.
This is easily fixed:
```
systemd.services.kubelet.path = [pkgs.e2fsprogs];
```
