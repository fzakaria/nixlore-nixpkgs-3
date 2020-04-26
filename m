From: "Nos-" <Nos-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -iA nixos.pinentry_qt5` installs `pinentry` instead of pinentry_qt5
Date: Sun, 26 Apr 2020 12:37:16 +0000
Message-ID: <85712.c619543156@nixpkgs.nixlore.dev>
In-Reply-To: <85712@nixpkgs.nixlore.dev>
References: <85712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85712#issuecomment-619543156
X-GitHub-Login: Nos-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this setting (`pinentryFlavor = "gtk2";`) it worked for me now (after nixos-rebuild and reboot):

```
  programs.gnupg.agent = {
    enable = true;
#    enableSSHSupport = true;
    pinentryFlavor = "gtk2";
  };
```
But the bug with `pinentryFlavor = "qt";` remains unsolved.
