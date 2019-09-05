From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Thu, 05 Sep 2019 01:25:22 +0000
Message-ID: <67704.c528155928@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-528155928
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the missing gsettings schemas available from sway by computing the missing path like this:
```
schema = pkgs.gsettings-desktop-schemas;
datadir = "${schema}/share/gsettings-schemas/${schema.name}";
```

And then exporting it to sway's environment by adding the following to sway's ```extraSessionCommands```:
```
XDG_DATA_DIRS=${datadir}:$XDG_DATA_DIRS
```
Now the ```org.gnome.desktop.interface``` schema can be accessed from sway.
