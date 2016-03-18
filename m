From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx input method do not work on unstable and 16.03
Date: Fri, 18 Mar 2016 15:17:10 +0000
Message-ID: <14019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14019
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux Silicate 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78286.0bf8a1a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre78286.0bf8a1a"
## Describe your issue here

I can use fcitx (everything works fine) if I do my nixos-rebuild after #11254 (I git-checkout that commit on nixos-unstable)
but it will not work if I use the latest nixos-unstable or nixos-16.03-beta. 

My .xsession-errors have nothing different when fcitx is not working.
### Expected result

The input method should be switched when I press ctrl-space.
### Actual result

There is no response when I press ctrl-space.
### Steps to reproduce

I use this configuration:

```
i18n = {
  consoleKeyMap = "us";
  defaultLocale = "en_US.UTF-8";
   inputMethod = {
      enabled = "fcitx" ; 
      fcitx.engines = with pkgs.fcitx-engines; [ hangul mozc anthy chewing table-other ];
  } ; 
};
```

@ericsagnes, thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14019
