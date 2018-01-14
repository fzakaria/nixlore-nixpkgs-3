From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sun, 14 Jan 2018 22:17:23 +0000
Message-ID: <33675.c357547254@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357547254
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that is possible, @bachp. See https://github.com/garbas/nixpkgs-python. But then, it cannot be included in nixpkgs from my understanding.
I think it is more helpful to include a basic home-assistant package in Nixpkgs, which allows us to write a NixOS module for it. It is very easy to spot missing dependencies because `hass` will print error messages like `ModuleNotFoundError: No module named 'netdisco'`.
Maybe we could add a list of possible `extraBuildInputs` (together with the components that require them) on https://nixos.org/nixos/manual/options.html.
