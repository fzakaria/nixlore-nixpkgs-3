From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nasty: init at 0.6
Date: Fri, 02 Oct 2015 19:58:56 +0000
Message-ID: <10189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10189
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it compiles and can get started, but don't work.

always the gpg-agent get's started and asks for the password.
this is a known problem of this program: http://manpages.ubuntu.com/manpages/trusty/man1/nasty.1.html

i tried one hour to fix it but it isn't worth the time since it is just a proof-of-concept.

if someone want to use it, one have to disable the asking for the passphrase.

you can `nix-env -iA nixos.pinentry` and create the file `~/.gnupg/gpg-agent.conf`
get the path `whereis pinentry-curses`
and put it in the file like:
`pinentry-program /nix/store/379aaq5g4mjfg34pkz1rx5h02f3zk6sx-user-environment/bin/pinentry-curses`
this way not a windows opens but you get asked on the console. nasty still don't do anything...

https://dilawarnotes.wordpress.com/2013/02/13/disable-gpg-gui-asking-for-paraphrase/

maybe we don't add this to nixpkgs or mark it as broken?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10189
base-commit: b345f70939ca0249b9fc019d7c6acd2398f869d1
