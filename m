From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome 3 touchscreen issue: touch events crash Gnome session
Date: Sun, 29 Oct 2017 22:53:42 +0000
Message-ID: <25968.c340309898@nixpkgs.nixlore.dev>
In-Reply-To: <25968@nixpkgs.nixlore.dev>
References: <25968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25968#issuecomment-340309898
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding caribou fixed it for me as well (on a Dell laptop even).

It appears that gnome-shell uses caribou as a build input: https://github.com/NixOS/nixpkgs/blob/0d6822be2bcb3898f6686eb232a8fc0a87e97348/pkgs/desktops/gnome-3/core/gnome-shell/default.nix#L24

Maybe it needs to be a `propagatedBuildInputs` instead?  I can make a patch.
