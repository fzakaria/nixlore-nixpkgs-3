From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PYTHONPATH is not set when using nix-shell and pythonFull
Date: Sat, 26 Apr 2014 09:45:41 +0000
Message-ID: <2411.c41464590@nixpkgs.nixlore.dev>
In-Reply-To: <2411@nixpkgs.nixlore.dev>
References: <2411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2411#issuecomment-41464590
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing `pkgs.python27Full` to `pkgs.python27` fixes the problem. It seems setuptools setup-hook does not propagate because it's using `buildEnv`. cc @peti
