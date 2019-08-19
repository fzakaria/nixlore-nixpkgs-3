From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 19 Aug 2019 21:42:00 +0000
Message-ID: <40878.c522765408@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-522765408
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm struggling to find a way to represent that configuration snippet as a nixos option that can be generalized to just mean `bash` or `zsh` support for vte terminals.
> 
> For example it could be `programs.vte.enableBashIntegration` but vte isn't a program.

Since the VTE lib comes from `gnome3.vte`,  what about something like `environment.gnome3.enableBashIntegration` ?
In the same way we have `environment.gnome3.excludePackages`.

`environment` also have a bunch of shell configuration (`loginShellInit`, `shellAliases`, `shells`, ...), so it could make sens.
