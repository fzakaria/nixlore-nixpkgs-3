From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: switch to Meson build and update deps
Date: Mon, 24 Feb 2020 15:38:43 +0000
Message-ID: <80293.c590389537@nixpkgs.nixlore.dev>
In-Reply-To: <80293@nixpkgs.nixlore.dev>
References: <80293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80293#issuecomment-590389537
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-linux` build is failing because unlike `flashrom` `Makefile`, `meson.build` doesn't feature any platform support checks. Compare:

- https://github.com/flashrom/flashrom/blob/afc3ad64300bbcc14266e645beec897ef06df13d/Makefile#L413-L451
- https://github.com/flashrom/flashrom/blob/324929c3d725ce264b2390525dbc9070f6029cc4/meson.build
