From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Tue, 27 Feb 2024 15:41:23 +0000
Message-ID: <85336.c1966848463@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-1966848463
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following configures user `pkel` with password `test123` without plaintext in the nix store

But it will store the password hash into nix store, which is then public and can be attacked offline 🙂 .
We still need a way to use a secret management scheme, but @universenox seems to have implemented something in https://github.com/NixOS/nixpkgs/pull/290485, which I hope can be merged quickly.
