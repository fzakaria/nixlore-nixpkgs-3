From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [documentation] misleading section in the manual
Date: Thu, 19 Jun 2014 12:37:59 +0000
Message-ID: <2715.c46554773@nixpkgs.nixlore.dev>
In-Reply-To: <2715@nixpkgs.nixlore.dev>
References: <2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2715#issuecomment-46554773
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my two cents:
It's to complex in it's initial approach. It's more of a manual for those who already have an acquiantance with the nix system. Instead of beginning with `nix-env -qaf`, how about starting with `nix-env -qa --description`, then `nix-env -qaP` (to distinguish package name from package path) and THEN move on to `nix-env -qaf` to illustrate that you can fetch binary builds from other servers other than the NixOS nixpkgs.

I'd also add a little "tip" box, refering to the `|` as a pipe and `grep` command as a file and/or output searching tool, along with links to online man pages regarding the two.

It does say "Basic package management"... and though the descriptions and explanations are very clear (even above package management - it's very concisely written) it begins abruptly by explaining the least common method of using `nix-env` to search for packages. Everyone I've asked suggests `nix-env -qaP |grep <packagename>`. The `' \* '` portion is no longer necessary, so you can simply do `nix-env -qa` and get the same results as `nix-env -qa '*'`. Using a specific nixpkgs version or channel should be specified after the fact that basic operations have been made clear.
