From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox and Chromium "set as default" not including wrapper
Date: Fri, 01 Jan 2016 20:59:53 +0000
Message-ID: <4370.c168336980@nixpkgs.nixlore.dev>
In-Reply-To: <4370@nixpkgs.nixlore.dev>
References: <4370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4370#issuecomment-168336980
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A possibly reasonable option in the case of Firefox would be to disable the default browser check using the `mozilla.cfg` preferences file, and write a custom dialog for selecting the default browser in the wrapper itself, a very rough basis being:

``` bash
if check_is_not_default_browser && [ ! -e ~/.config/nix-wrappers/firefox/never-ask ]; then
  yad --title="Default browser" --text="Would you like to set Firefox as your default browser?" --button="gtk-ok:0" --button="gtk-cancel:1" --button="Never:2" --center
  if [ $? -eq 0 ]; then
    xdg-mime default firefox.desktop text/html
    xdg-mime default firefox.desktop x-scheme-handler/http
    xdg-mime default firefox.desktop x-scheme-handler/https
    xdg-mime default firefox.desktop x-scheme-handler/about
  elif [ $? -eq 2 ]; then
    echo 1 > ~/.config/nix-wrappers/firefox/never-ask
  fi
fi
```

According to a google, similar should work for Chrome/Chromium, except passing `--no-first-run --no-default-browser-check` instead of messing with config files.

Opinions?
