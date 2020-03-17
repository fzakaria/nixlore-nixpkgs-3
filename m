From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams: Not working outside desktop environments
Date: Tue, 17 Mar 2020 16:10:11 +0000
Message-ID: <82748.c600157125@nixpkgs.nixlore.dev>
In-Reply-To: <82748@nixpkgs.nixlore.dev>
References: <82748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82748#issuecomment-600157125
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaaah ignore pls, apparently running gnome-keyring as a process was not enough, setting
```
services.gnome3.gnome-keyring.enable = true;
```
on the system configuration made it possible to login.
