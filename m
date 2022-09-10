From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Sat, 10 Sep 2022 13:56:46 +0000
Message-ID: <47340.c1242734758@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-1242734758
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have `firefox` (*not* `firefox-bin`, so this is unrelated to any of that discussion above) from `nix-env` (I've been meaning to switch to `home-manager` on this machine too, just didn't get around it) and I was a bit confused regarding the Plasma integration addon.

This seems to have done the job though, so [the note on the wiki](https://nixos.wiki/wiki/Firefox#nativeMessagingHosts_don.27t_work) seems incorrect:
```console
$ ls -l $(dirname $(readlink $(which firefox)))/../lib/mozilla/native-messaging-hosts/
total 0

$ nano ~/.nixpkgs/config.nix 

$ cat ~/.nixpkgs/config.nix
{
  firefox.enablePlasmaBrowserIntegration = true;

  # ... the rest of my `config.nix` file ...
}

$ nix-env -iA nixos.firefox
replacing old 'firefox-103.0.2'
installing 'firefox-103.0.2'
this path will be fetched (0.57 MiB download, 4.82 MiB unpacked):
  /nix/store/6c79h7gb5gvgpd4938yxg2zdffbd3h2j-firefox-103.0.2
copying path '/nix/store/6c79h7gb5gvgpd4938yxg2zdffbd3h2j-firefox-103.0.2' from 'https://cache.nixos.org'...
building '/nix/store/bqgyzgm7xpn5pgd9rnx3w7xrxw0m46ip-user-environment.drv'...

$ ls -l $(dirname $(readlink $(which firefox)))/../lib/mozilla/native-messaging-hosts/
total 9
lrwxrwxrwx 1 root root 152 Jan  1  1970 org.kde.plasma.browser_integration.json -> /nix/store/s718ag183gd8chm757gzy49i1wdh306p-plasma-browser-integration-5.25.4/lib/mozilla/native-messaging-hosts/org.kde.plasma.browser_integration.json
```

So it seems like `~/.nixpkgs/config.nix` plays *all* the roles of `nixpkgs.config` but for per-user `nix-env` - which makes perfect sense, but I wasn't sure until I tried. I assume that it would be easier to just add `firefox` to my system-wide packages (since then e.g. `enablePlasmaBrowserIntegration` is already automatically set).

Now to restart Firefox and see if it *really* works!

**EDIT**: yupp, finally have Plasma Browser Integration working in Firefox! (I think I only ever had it working in Chromium accidentally because I had that installed system-wide from ages ago, hah)
