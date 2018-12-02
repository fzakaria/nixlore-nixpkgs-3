From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: add pmount programs module
Date: Sun, 02 Dec 2018 21:43:09 +0000
Message-ID: <51406.c443544915@nixpkgs.nixlore.dev>
In-Reply-To: <51406@nixpkgs.nixlore.dev>
References: <51406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51406#issuecomment-443544915
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't users set security.wrappers themselves? It's not clearly documented what is going on behind the scenes here. This looks like it will let anyone use pmount as root. See #50480 for why we should try to avoid this.

Anyway, why can't we just use udiskctl? It should do the same thing without the SUID bit.
