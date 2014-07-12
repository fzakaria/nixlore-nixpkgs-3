From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd-sysusers
Date: Sat, 12 Jul 2014 17:24:46 +0000
Message-ID: <3191.c48818430@nixpkgs.nixlore.dev>
In-Reply-To: <3191@nixpkgs.nixlore.dev>
References: <3191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3191#issuecomment-48818430
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd-sysusers doesn't let you specify passwords, so this issue doesn't handle them. Passworded users will be elsewhere, e.g. with `altfiles` they'll be in `/var/lib/nss`, with the typical world-readable `passwd`  and root-readable `shadow` split, and you can handle those files and the passwords they contain any way you choose, either with Nix or by hand. Or you can use a bigger solution, e.g. sssd or LDAP.
