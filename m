From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Sat, 14 Jan 2017 11:29:02 +0000
Message-ID: <21851.c272618363@nixpkgs.nixlore.dev>
In-Reply-To: <21851@nixpkgs.nixlore.dev>
References: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851#issuecomment-272618363
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found the issue. It's this line here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome-3/3.22/core/gnome-shell/default.nix#L28

It propagates python3 as dependency making gnome-tweak-tool compile to python3 even though the library does not support it. Should gnome-shell really propagate python3? Is it possible for gnome-tweak-tool to override this propagation?
