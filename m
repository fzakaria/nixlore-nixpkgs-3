From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writefreely: init at 0.10.0
Date: Sat, 13 Jul 2019 16:32:24 +0000
Message-ID: <64564.c511135638@nixpkgs.nixlore.dev>
In-Reply-To: <64564@nixpkgs.nixlore.dev>
References: <64564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64564#issuecomment-511135638
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error comes from not running https://github.com/writeas/writefreely/blob/develop/Makefile#L113
> We'll probably need a separate drv for the go-bindata executable.

This should be done in the [preBuild hook](https://github.com/NixOS/nixpkgs/blob/6cc4c0a50d85f5eef4468ce4fa84c331496c77a6/pkgs/development/go-modules/generic/default.nix#L63). However, it's not possible to pass that to the modules yet and it needs some work. I don't have any resources this weekend/week so it'll have to wait till next weekend unless someone wants to take a stab at it first.
