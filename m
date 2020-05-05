From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: gsettings executed from sway/config fails
Date: Tue, 05 May 2020 10:18:10 +0000
Message-ID: <67704.c623971716@nixpkgs.nixlore.dev>
In-Reply-To: <67704@nixpkgs.nixlore.dev>
References: <67704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67704#issuecomment-623971716
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, this issue is still open. Here is my sway configuration:
```
sway = {
  enable = true;
  extraPackages = with pkgs; [ some_packages ];
  wrapperFeatures.gtk = true;
  extraSessionCommands = "export MOZ_ENABLE_WAYLAND=1";
};
```

Is it a config issue on my side?

edit: some more information:
error message given by atom: `GLib-GIO-ERROR **: 12:13:26.961: No GSettings schemas are installed on the system`

`$XDG_DATA_DIR` as given by termite: `/nix/store/7m99r1fx36zndgxrilg6kppg8k0d6pjb-termite-15/share:/nix/store/6yrlycwcnxlgg6bkhq4jvwmahyrj00id-gtk+3-3.24.17/share/gsettings-schemas/gtk+3-3.24.17:/nix/store/78x2nyfhhili5ijd6l74z3flj63p92s0-gsettings-desktop-schemas-3.36.0/share/gsettings-schemas/gsettings-desktop-schemas-3.36.0:/home/my_user/.nix-profile/share:/etc/profiles/per-user/my_user/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share`

`$XDG_DATA_DIR` as given by other terminals: `/home/my_user/.nix-profile/share:/etc/profiles/per-user/my_user/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share`
