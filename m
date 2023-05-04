From: "Vtec234" <Vtec234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Thu, 04 May 2023 02:50:23 +0000
Message-ID: <24485.c1534010458@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-1534010458
X-GitHub-Login: Vtec234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to use the built-in system fonts as well? It appears to break the purity but that's still pretty useful...

There doesn't seem to be an answer anywhere in this thread, and I just ran into this issue. The fix is very simple - add the system font directories to `fontDirectories`. For example:
```nix
{
  FONTCONFIG_FILE = pkgs.makeFontsConf { fontDirectories = [
      "/Library/Fonts"
      "/System/Library/Fonts"
      "/Users/USER/Library/Fonts"
      pkgs.lmodern
    ]; };
}
```
