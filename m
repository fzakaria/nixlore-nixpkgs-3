From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon is not on the PATH
Date: Sat, 21 Jan 2017 10:13:35 +0000
Message-ID: <21782.c274252548@nixpkgs.nixlore.dev>
In-Reply-To: <21782@nixpkgs.nixlore.dev>
References: <21782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21782#issuecomment-274252548
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need `gnome-settings-daemon`, setup your xsession startup script with nix (`pkgs.writeScriptBin`) and refer to it as `${pkgs.gnome3.gnome_settings_daemon}/libexec/gnome-settings-daemon`.

I would consider `gnome-settings-daemon` to be an internal component of GNOME, not a user program.
