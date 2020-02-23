From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql fails to start if dataDir is not default
Date: Sun, 23 Feb 2020 13:33:25 +0000
Message-ID: <80827.c590069349@nixpkgs.nixlore.dev>
In-Reply-To: <80827@nixpkgs.nixlore.dev>
References: <80827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80827#issuecomment-590069349
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks line `chmod` should be a one time required step and you're good to go :+1:

https://github.com/NixOS/nixpkgs/blob/e17dff11049665db53d2f7096f9f23ec224237ab/nixos/modules/services/databases/postgresql.nix#L290

Looks like `mkdir` with both `-p` and `-m` together pushes permissions up to all new parent directories. The `postgresql` module is still using `PermissionsStartOnly` (which is deprecated) so the module should be updated to remove that and fix your issue at the same time.

Thanks for reporting!
