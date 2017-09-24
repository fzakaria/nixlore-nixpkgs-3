From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Sun, 24 Sep 2017 02:21:13 +0000
Message-ID: <29675.c331682205@nixpkgs.nixlore.dev>
In-Reply-To: <29675@nixpkgs.nixlore.dev>
References: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675#issuecomment-331682205
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh okay in that case maybe try replacing `oraclejdk8` with `oraclejdk8distro`? So `let oraclejdk8distro = ...    in pkgs.oraclejdk8distro.overrideAttrs` and keep `(oraclejdk8distro true true)` in `environment.systemPackages`.

I'm not 100% sure if that would work but to me it seems like it could.. :/

PS - Also, I would try this myself but I don't have the time nor resources (running low on disk space), and also I don't want to set `allowUnfree = true;`.
