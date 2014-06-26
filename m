From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium: extensions can't create tray icons
Date: Thu, 26 Jun 2014 21:33:40 +0000
Message-ID: <3092.c47283060@nixpkgs.nixlore.dev>
In-Reply-To: <3092@nixpkgs.nixlore.dev>
References: <3092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3092#issuecomment-47283060
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily, for testing the following should do it:
``` sh
nix-build -E '(import <nixpkgs> {}).chromium.override { gnomeSupport = true; }'
```
You should then have a symlink called `result` that points to the store path, which you can use to test it.

If you want to have this override in your `~/.nixpkgs/config.nix`, something like this can be used:
``` nix
{
  packageOverrides = pkgs: {
    chromium = pkgs.chromium.override {
      gnomeSupport = true;
    };
  };
}
```
And as for `libappindicator`, I'm not even sure whether it is needed as a direct dependency.
