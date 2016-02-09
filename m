From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Tue, 09 Feb 2016 09:55:25 +0000
Message-ID: <8247.c181789097@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-181789097
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using /nix/var/nix/profiles/default/etc/ssl/ might work if nix-env detects the location of the trust store.
However, this is not as flexible as /nix/etc/ssl/ which could be changed independently of the current environment. 
Admitedly, there is no reason to change this once the /nix tree is installed.
