From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make mpv mpris plugin install script not as $out
Date: Thu, 18 Jul 2019 08:01:37 +0000
Message-ID: <64976.c512709688@nixpkgs.nixlore.dev>
In-Reply-To: <64976@nixpkgs.nixlore.dev>
References: <64976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64976#issuecomment-512709688
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> linking the way you've suggested here is impractical

I'm not sure I agree. As I said in my first comment, **only now**, users can install this package to their environment and link: `~/.nix-profile/etc/mpv/scripts/mpris.so` to `~/.config/mpv/scripts/`. Without this change, the resulting `mpris.so` file resides somewhere on the store as the file itself (`/nix/store/pn63s7zds9sj58qzc0wm2xq5gg7913j9-mpv-mpris-0.2.so`) and it's impossible to predict it's path through updates (and garbage collections) if you want to link it to `~/.config/mpv/scripts/`.

> apparently you can load a plugin if you just pass --script $path_to_so on the command line. Can we use that feature somehow within nix?

However, after some investigation, it seems it is possible to use this plugin as is using [mpv's wrapper a.k.a the derivation named `mpv-with-scripts`](https://github.com/NixOS/nixpkgs/blob/db858b4d3032aec35be7e98a65eb9b91b63671ef/pkgs/applications/video/mpv/wrapper.nix) but I couldn't figure that out until now. In any case this is lack of documentation. I've managed to do it by adding the following to my `~/.config/nixpkgs/config.nix`:

```nix
    mpv-with-scripts = pkgs.mpv-with-scripts.override {
      scripts = [pkgs.mpvScripts.mpris];
    };
```

Feel free to close this as merging it would break users who have used this method until now. As for the documentation, I think this is the kind of stuff that should enter the WiKi. I'll add a page for MPV when I'll find time.

EDIT:

I've documented what I learned in the WiKi: https://nixos.wiki/wiki/MPV
