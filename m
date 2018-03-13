From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: materia-theme: check boxes broken (at least in Firefox)
Date: Tue, 13 Mar 2018 17:28:16 +0000
Message-ID: <36827.c372749951@nixpkgs.nixlore.dev>
In-Reply-To: <36827@nixpkgs.nixlore.dev>
References: <36827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36827#issuecomment-372749951
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you configure gtk to use the theme? I think just installing the package won't do anything.
For instance I have
```nix
{
  environment.variables = rec {
    XDG_DATA_DIRS   = lib.mkForce "${pkgs.materia-theme}/share:$XDG_DATA_DIRS";
    GTK2_RC_FILES   = "${pkgs.materia-theme}/share/themes/Materia-dark/gtk-2.0/gtkrc";
  };

  environment.etc."xdg/gtk-3.0/settings.ini" = {
    mode = "444";
    text = ''
      [Settings]
      gtk-theme-name=Materia-light-compact
      gtk-icon-theme-name=Paper
      gtk-font-name=Noto Sans 12
    '';
  };

  environment.systemPackages = with pkgs; [
    gtk-engine-murrine
    paper-icon-theme
    gnome3.adwaita-icon-theme
  ];
}
```
