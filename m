From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.appindicator: init at v22
Date: Fri, 26 Oct 2018 17:28:37 +0000
Message-ID: <34953.c433483946@nixpkgs.nixlore.dev>
In-Reply-To: <34953@nixpkgs.nixlore.dev>
References: <34953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34953#issuecomment-433483946
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@goodwillcoding Did you enable it in GNOME Tweaks?

Alternately, you can add something like the following to your `configuration.nix` but then you need to make sure the dconf database does not set the key (`dconf reset /org/gnome/shell/enabled-extensions`) since this just overrides the default value.

```
services.xserver.desktopManager.gnome3.extraGSettingsOverrides = ''
  [org.gnome.shell]
  enabled-extensions=['dash-to-dock@micxgx.gmail.com', 'nohotcorner@azuri.free.fr', 'appindicatorsupport@rgcjonas.gmail.com', 'GPaste@gnome-shell-extensions.gnome.org', 'mediaplayer@patapon.info', 'ubuntu-appindicators@ubuntu.com']
'';
```

Last, you could store the value in a dconf db declaratively, but that is more involved at the moment: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-426320671
