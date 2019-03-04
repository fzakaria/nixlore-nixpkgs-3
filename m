From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pugixml: Fix pkg-config file installation and use fetchFromGitHub [19.03]
Date: Mon, 04 Mar 2019 18:04:24 +0000
Message-ID: <56832.c469354052@nixpkgs.nixlore.dev>
In-Reply-To: <56832@nixpkgs.nixlore.dev>
References: <56832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56832#issuecomment-469354052
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

filezilla builds, but fails to execute with a SIGSEGV. That's probably a conflict on my system, but I'd prefer if someone else could verify this.
```
$ LANG=C /nix/store/plac3bfdrqrmwz5ywlg6rdxwfq2pig63-filezilla-3.31.0/bin/filezilla
Reading locale option from /home/dfrank/.config/filezilla/filezilla.xml

(filezilla:10342): Gtk-WARNING **: 19:03:54.066: Unable to locate theme engine in module_path: "adwaita",

(filezilla:10342): Gtk-WARNING **: 19:03:54.070: Unable to locate theme engine in module_path: "adwaita",
Segmentation fault
```
