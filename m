From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash syntax error with python36
Date: Mon, 21 May 2018 14:37:36 +0000
Message-ID: <40804.c390673343@nixpkgs.nixlore.dev>
In-Reply-To: <40804@nixpkgs.nixlore.dev>
References: <40804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40804#issuecomment-390673343
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we still have some problems with nix-shell impurely accessing `/bin/bash` instead of the nix provided one. Maybe comparing `dtruss -f nix-shell --pure  -p python36` with `dtruss -f nix-shell -p python36` reveals something.
