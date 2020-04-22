From: "jaredramirez" <jaredramirez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn package pins nodes 8 and ignores node 10 installed via default.nix
Date: Wed, 22 Apr 2020 19:08:19 +0000
Message-ID: <53820.c617973476@nixpkgs.nixlore.dev>
In-Reply-To: <53820@nixpkgs.nixlore.dev>
References: <53820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53820#issuecomment-617973476
X-GitHub-Login: jaredramirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else using [`nvm`](https://github.com/nvm-sh/nvm):
With nvm, you can't have any version of node to be installed with yarn. To solve this, you can do: `(pkgs.yarn.override { nodejs = null; })`
