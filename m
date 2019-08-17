From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra newlines in `/etc/shadow` break auth
Date: Sat, 17 Aug 2019 13:03:28 +0000
Message-ID: <66745.c522234874@nixpkgs.nixlore.dev>
In-Reply-To: <66745@nixpkgs.nixlore.dev>
References: <66745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66745#issuecomment-522234874
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mkpasswd` recommended in https://github.com/NixOS/nixpkgs/blob/a4179730db4bac01403386c943ca5ec4f7d4d3be/nixos/modules/config/users-groups.nix#L29 writes newlines at end of file. If you `mkpasswd -m sha-512 password > fpc/password.enc`, it puts a `\n` at the end.

I suspect that nothing checks for illegal characters on the way to its use at https://github.com/NixOS/nixpkgs/blob/a4179730db4bac01403386c943ca5ec4f7d4d3be/nixos/modules/config/update-users-groups.pl#L279

Probably the `hashedPassword` option should not accept values that break the syntax of `/etc/shadow` with newlines.
