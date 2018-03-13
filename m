From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: materia-theme: check boxes broken (at least in Firefox)
Date: Tue, 13 Mar 2018 20:21:02 +0000
Message-ID: <36827.c372804909@nixpkgs.nixlore.dev>
In-Reply-To: <36827@nixpkgs.nixlore.dev>
References: <36827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36827#issuecomment-372804909
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did install the theme only for my user via `nix-env` and then selected it with `lxappearance` (which ultimately writes `~/.gtkrc-2.0` and `~/.config/gtk-3.0/settings.ini`).
Your solution led me to the issue though: when I export `XDG_DATA_DIRS` with the path to materia, the checkboxes work correctly.

That brings me to the following questions:
1) Why can't the theme find its files through `~/.nix-profile/share/themes/Materia` – which is properly exported in `XDG_DATA_DIRS` by default?
2) Is it possible to export the `XDG_DATA_DIRS` for a user only? Themes should not be configured globally for all users imo.
