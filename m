From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Tue, 21 Jan 2025 20:17:30 +0000
Message-ID: <12757.c2605654661@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-2605654661
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adjusted that fix to something like

```nix
home.activation.linkDesktopFiles = lib.hm.dag.entryAfter ["installPackages"] ''
    if [ -d "${config.home.profileDirectory}/share/applications" ]; then
      rm -rf ${config.home.homeDirectory}/.local/share/applications
      mkdir -p ${config.home.homeDirectory}/.local/share/applications
      for file in ${config.home.profileDirectory}/share/applications/*; do
        ln -sf "$file" ${config.home.homeDirectory}/.local/share/applications/
      done
    fi
  '';
```

because `profileDirectory` is not always `${config.home.homeDirectory}/.local`. I think that for extra points we should also consider changing `${config.home.homeDirectory}/.local/share` in favor of `$XDG_DATA_HOME`.

(And last, `XDG_CURRENT_DESKTOP` isn't current set for me during activation ...)
