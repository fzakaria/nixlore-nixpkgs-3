From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Thu, 12 Jul 2018 09:50:58 +0000
Message-ID: <40355.c404456799@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-404456799
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this for now by remounting /nix/var/nix/db as read/write within the container:
`mount -o remount,rw /nix/var/nix/db`
