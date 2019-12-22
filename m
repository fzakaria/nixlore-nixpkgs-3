From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: forced change permissions
Date: Sun, 22 Dec 2019 17:46:34 +0000
Message-ID: <76174.c568287028@nixpkgs.nixlore.dev>
In-Reply-To: <76174@nixpkgs.nixlore.dev>
References: <76174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76174#issuecomment-568287028
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-568277115, please use

> `z ${cfg.stateDir}/logs/*` 6?? ...`

We don't want to make log files executable.

We should however have a discussion about `??` (the permissions for group and other), as well as about how to handle `${cfg.stateDir}/*_temp` (and contents in there).
