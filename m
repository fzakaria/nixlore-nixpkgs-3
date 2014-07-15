From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] my-env: Support for running command directly by load-env-xxx script
Date: Tue, 15 Jul 2014 08:56:25 +0000
Message-ID: <3254.c49006378@nixpkgs.nixlore.dev>
In-Reply-To: <3254@nixpkgs.nixlore.dev>
References: <3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3254#issuecomment-49006378
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, two other issues:
- `nix-shell` is about 200ms slower (because it checks nix files), which is inconvenient for small scripts
- `nix-shell --command` can't be added as a shell alias because it requires you to quote arguments
