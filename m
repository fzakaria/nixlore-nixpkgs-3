From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to reset all confgi files of a package?
Date: Mon, 12 Jun 2017 15:00:24 +0000
Message-ID: <26533.c307816102@nixpkgs.nixlore.dev>
In-Reply-To: <26533@nixpkgs.nixlore.dev>
References: <26533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26533#issuecomment-307816102
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there any way to start a package by setting "etc" and "Home" directory custom?

`HOME="$(mktemp -d)" command --with arguments` should work for
overriding home directory for most packages (OpenSSH would say this is
not secure and take the entry from `/etc/passwd`, though).

`/etc/` is a fixed absolute path, but as a user you are cannot write to
most places in `/etc/` anyway (and you definitely cannot write to
`/nix/store/hash-name-version/etc/`, in case package uses it).
