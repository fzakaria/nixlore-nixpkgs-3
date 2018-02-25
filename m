From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: fix gcc 7.3 support
Date: Sun, 25 Feb 2018 05:52:00 +0000
Message-ID: <35420.c368285666@nixpkgs.nixlore.dev>
In-Reply-To: <35420@nixpkgs.nixlore.dev>
References: <35420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35420#issuecomment-368285666
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the mess, in fact we still need to patch `0.9.5`.

We should patch the `glm-0.9.5`, not update to `glm-0.9.9-a2` because:

- `openrw`, `kicad-unstable`, `gource`, and `logstalgia`: they depend on `glm`, currently fails to build on master, works if we patch `0.9.5`, fails if we update glm to `0.9.9-a2`
- `slop` and `maim`: depend on `glm`, currently fails to build on master, works if we patch `0.9.5` or update to `0.9.9-a2`
- `libreoffice`, `odpdown`, `arx-libertatis` and `libreoffice`: depend on `glm`, always success to build

So the only way to make all packages depends on `glm` builds with gcc 7.3, is to patch glm `0.9.5`
