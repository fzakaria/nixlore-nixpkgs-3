From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spam Assassin Server: IPv6 related error in Perl when invoking sa-update
Date: Tue, 15 Nov 2016 22:38:06 +0000
Message-ID: <20450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20450
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running sa-update, I get the following error:

> Use of uninitialized value in subroutine entry at /nix/store/mj2i6iayh4n39b08v8r5b41fh1b43as4-perl-5.22.2/lib/perl5/5.22.2/x86_64-linux-thread-multi/Socket.pm line 844.
> Bad arg length Socket::pack_sockaddr_in6, length is 0, should be 16 at /nix/store/mj2i6iayh4n39b08v8r5b41fh1b43as4-perl-5.22.2/lib/perl5/5.22.2/x86_64-linux-thread-multi/Socket.pm line 844.
>

The version of Spam Assassin is 3.4.1 and it seems to be the latest stable version.  My guess is that the Perl version is a bit too old. What I can see from spamassassin.nix, no perl package and version is specified. Is that really right?

### Steps to reproduce
Activate Spam Assassin Server in configuration.nix with:
services.spamassassin.enable = true;

Run 'sa-update'.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.1026.5ddaca1 (Flounder)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.1026.5ddaca1"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20450
