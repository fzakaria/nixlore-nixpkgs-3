From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Tue, 24 Nov 2026 11:06:26 +0000
Message-ID: <584562.c7129663939@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7129663939
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124110626.-BIAi08TkSBuPTTci8_kfUDqPodAM5Wktj75PvAnMx0@z>

@endgame Thanks for retesting. Did you also activate a NixOS configuration with the updated graphics module? Could you check whether your running system has the driver dependency list?

```sh
ls -l /run/opengl-driver-closure
test -s /run/opengl-driver-closure && head /run/opengl-driver-closure
```

If the file is missing and your NixOS flake has an input named `nixpkgs`, you can temporarily activate your configuration against the PR revision:

```sh
sudo nixos-rebuild test --flake /path/to/your/config#hostname \
  --override-input nixpkgs github:schembriaiden/nixpkgs/94043e0d2db26e47b6bf469047b6edb70233d78b
```

This leaves your default boot generation in place. Once the file exists, could you relaunch the Ladybird build from the PR and try https://get.webgl.org/ again? If WebGL still fails, please share the output of `ls -l /run/opengl-driver-closure` and the new terminal logs.
