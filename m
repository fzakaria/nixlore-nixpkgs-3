From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setup of Rmilter and Rspamd for spam filtering?
Date: Fri, 25 Nov 2016 14:39:51 +0000
Message-ID: <20715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20715
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to setup up some simple spam filter on my local machine and will interact with it from my email client MU4E in Emacs. Can anyone provide some information about how to setup these? I can probably figure out how to use the client from Emacs, but if you can help out with setting up the server parts, I would be happy.

I was first thinking about setting up Spamassassin but when I found out about Rmilter and Rspamd I thought I would give it a try. Do you have any recommendations for one or the other?

On this page https://rspamd.com/doc/quickstart.html#rmilter-setup, I read "...install rmilter package instead of rspamd...".

What I understand, since they on the above page and here https://rspamd.com/doc/quickstart.html#running-rspamd say that both daemons must be run, I suppose I need to set these to true:
services.rmilter.rspamd.enable
services.rspamd.enable

Is this right?

What I undersstand I need to install both rmilter and rspamd packages, since the latter contains the client rspamc.

It would be great if someone can clarify things for me, thanks. :)

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.1062.daed850 (Flounder)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.1062.daed850"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20715
