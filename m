From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: raw sockets capabilities for wine-preloader
Date: Fri, 20 Oct 2017 11:43:31 +0000
Message-ID: <30604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30604
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Whenever a win program needs raw socket access to function properly it fails under wine unless special capabilities are set on `wine-preloader` via

```
sudo setcap cap_net_raw+epi /usr/bin/wine-preloader
```
command ([Issue on WineHQ forums](https://forum.winehq.org/viewtopic.php?f=8&t=27894)).

`cap_net_raw` is the [relevant capability](https://en.wikibooks.org/wiki/Grsecurity/Appendix/Capability_Names_and_Descriptions) and `+epi` creates a [rule](https://www.insecure.ws/linux/getcap_setcap.html) (`e` flag) allowing the capability for the process itself (`p` flag) and its children (`i` flag). I was not sure whether `p` flag was necessary so I made a check and it indeed is.

### Steps to reproduce

Windows' `ping` requires raw socket access to function properly so one use it for testing. Unfortunately the `ping` command provided by recent Wine versions seems  is a stub:

```
fixme:ping:main this command currently just sleeps based on -n parameter
```

## Fix

Custom apabilities are set, for instance, in the `mtr` package [definition](https://github.com/NixOS/nixpkgs/blob/4b78d44ab6a4c9d8f7b5c719985851f4a636b6ea/nixos/modules/programs/mtr.nix#L23):

```
  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [ mtr ];
    security.wrappers.mtr-packet = {
      source = "${pkgs.mtr}/bin/mtr-packet";
      capabilities = "cap_net_raw+p";
    };
  };
```
so the fix seems somewhat trivial.

## Security considerations?

Are there serious security disadvantages for making the resulting option enabled by default?

## Technical details

* System: (NixOS 17.03)
* Nix version: (nix-env (Nix) 1.11.14)
* Nixpkgs version: (`17.03.1931.8b8977f9ff`)
* Sandboxing enabled: (false)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30604
