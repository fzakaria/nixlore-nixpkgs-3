From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Gtk-WARNING **: Unable to locate theme engine in module_path: "murrine",
Date: Sat, 07 Mar 2015 17:26:17 +0000
Message-ID: <6698.c77699459@nixpkgs.nixlore.dev>
In-Reply-To: <6698@nixpkgs.nixlore.dev>
References: <6698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6698#issuecomment-77699459
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be fixed by setting:

```
GTK_PATH=~/.nix-profile/lib/gtk-2.0
```

The firefox wrapper contains this line:

> export GTK_PATH=$GTK_PATH${GTK_PATH:+:}/nix/store/v6advmc32999b2ckg43v9q8klz2agdc2-libcanberra-0.30/lib/gtk-2.0/
