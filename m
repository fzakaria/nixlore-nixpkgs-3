From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 13:48:44 +0000
Message-ID: <15531.c225435823@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225435823
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give the exact versions of g-o-a (and related programs) on your nixos, as well as your fedora installation?
Depending on your willingness to invest time and/or your skill level, you could go anywhere from running the daemon in debug mode, to running it in gdb, to help this along.
Often, errors in gnome programs are triggered by missing gobject-introspection files or gsettings-schema files (due to them not being on path), so that might be an avenue worth exploring.
It might also help to compare the build recipe of fedora with ours.
