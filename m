From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot make Qt 5 applications look like GTK applications
Date: Thu, 24 Nov 2016 21:55:02 +0000
Message-ID: <20017.c262848870@nixpkgs.nixlore.dev>
In-Reply-To: <20017@nixpkgs.nixlore.dev>
References: <20017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20017#issuecomment-262848870
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seconding this issue; an exploratory trip with `nix-repl` yields the following:
```
[root@desktop-home:/nix/var/nix/profiles]# nix-repl '<nixos>'
Welcome to Nix version 1.11.4. Type :? for help.

Loading ‘<nixos>’...
Added 6641 variables.

nix-repl> qt5.qtbase
«derivation /nix/store/b36bh8sx7v73d1csx6rjjv2wwm1iclp7-qtbase-5.6.1-1.drv»

nix-repl> qt5.qtbase.gtk
error: attribute ‘gtk’ missing, at (string):1:1
```
