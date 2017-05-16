From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Tue, 16 May 2017 21:59:14 +0000
Message-ID: <25838.c301927985@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-301927985
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be interested in this as well, currently my `/etc/nixos/configuration.nix` features:

```
  # this is needed so that gtk can find emacs key theme
  environment.extraInit = ''
    # argh
    mkdir ~/.themes/ 2>/dev/null
    ln -sf "${pkgs.gnome2.gtk}/share/themes/Emacs" ~/.themes/

    export XDG_DATA_DIRS="${pkgs.gnome3.gtk}/share:$XDG_DATA_DIRS"
  '';
```

:/
