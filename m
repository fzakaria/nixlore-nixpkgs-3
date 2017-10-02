From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Mon, 02 Oct 2017 07:42:32 +0000
Message-ID: <29957.c333462019@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333462019
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I do `nix-shell -p lua52Packages.cjson ~/nixpkgs2` even though buildLuaPackage automatically adds lua as a buildInput, it doesn't get pulled as python does

Certainly it doesn't, because `nix-shell -p` puts an already built package into the environment, and built packages have already used their buildInputs when they were built. You need to put lua into `propagatedNativeBuildInputs` (`propagatedBuildInputs` will also do). Have you tried https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333318019 ?
