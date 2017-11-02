From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chrome-gnome-shell: refactor
Date: Thu, 02 Nov 2017 20:29:21 +0000
Message-ID: <28882.rc148650543@nixpkgs.nixlore.dev>
In-Reply-To: <28882.patch.062cafab8cff@nixpkgs.nixlore.dev>
References: <28882@nixpkgs.nixlore.dev> <28882.patch.062cafab8cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28882#discussion_r148650543
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix b/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix
> @@ -1,31 +1,20 @@
> [...]
> -
> - postInstall = ''
> -    rm $out/etc/opt/chrome/policies/managed/chrome-gnome-shell.json
> -    rm $out/etc/chromium/policies/managed/chrome-gnome-shell.json
> -    wrapProgram $out/usr/bin/chrome-gnome-shell \
> -      --prefix PATH : '"${dbus}/bin"' \
> -      --prefix PATH : '"${gnome3.gnome_shell}/bin"' \
> -      --prefix PYTHONPATH : "$PYTHONPATH"

Why is the wrapper no longer needed?
