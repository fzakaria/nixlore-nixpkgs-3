From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcat-openbsd: out of date
Date: Thu, 18 Jan 2018 14:10:30 +0000
Message-ID: <34002.c358657444@nixpkgs.nixlore.dev>
In-Reply-To: <34002@nixpkgs.nixlore.dev>
References: <34002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34002#issuecomment-358657444
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue: `nixos/modules/config/system-path.nix` contains a reference to `pkgs.netcat` and I suppose that one overrides the `masterpkgs.netcat-openbsd` one.

`(stdenv.lib.meta.hiPrio masterpkgs.netcat-openbsd)` solves that.
