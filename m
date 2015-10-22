From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vino remote control is not working
Date: Thu, 22 Oct 2015 20:55:41 +0000
Message-ID: <10466.c150353760@nixpkgs.nixlore.dev>
In-Reply-To: <10466@nixpkgs.nixlore.dev>
References: <10466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10466#issuecomment-150353760
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only package missing that was required to make remote control work properly was libXtst. I have created a pull request #10552, which updates the dependencies of Vino to fix this.

The settings were missing in the dconf-editor because the scheme of Vino was not present. This can be resolved by adding `gnome3.vino` to the list of `services.xserver.desktopManager.gnome3.sessionPath` or by using nix-shell:

```
nix-shell -p gnome3.vino glib --run 'XDG_DATA_DIRS=$XDG_DATA_DIRS:$GSETTINGS_SCHEMAS_PATH dconf-editor'
```
