From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow to specify which package to use
Date: Mon, 21 Oct 2013 21:14:43 +0000
Message-ID: <1099.c26757166@nixpkgs.nixlore.dev>
In-Reply-To: <1099@nixpkgs.nixlore.dev>
References: <1099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1099#issuecomment-26757166
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's a different issue. having the module attempt an override of 
nginxFull(assuming it is built by hydra) wouldn't cause any rebuilds.

Alternatively you could try writing a multi-output derivation. Since modules 
are small and don't drag in significant(any?) deps, you can opt to compile 
everything and install only what's needed.
