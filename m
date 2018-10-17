From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor support makes it awkward to enable non-anonymous hidden service features
Date: Wed, 17 Oct 2018 12:45:35 +0000
Message-ID: <48622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48622
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Configuring Tor on NixOS using `services.tor` (`nixpkgs/nixos/modules/services/security/tor.nix`) on 7dea8e403e5 for non-anonymous hidden services involves jumping through some awkward hoops, mainly setting certain options to surprising values.  

### Steps to reproduce

Enable Tor and add these lines to its `extraConfig`:

```
HiddenServiceSingleHopMode 1
HiddenServiceNonAnonymousMode 1
```

The daemon will refuse to start up because `SocksPort 0` has not been included in the configuration.  The obvious fix for this would seem to be to set `services.tor.client.enable = false;` but this does not work.  It only omits all client-related configuration options from the generated torrc.

Instead, it is currently necessary to include this:

```
    services.tor.client =
    { enable = true;
      socksListenAddress = "0";
      socksListenAddressFaster = "0";
      socksIsolationOptions = [];
    };
```

It would be less surprising and more convenient if `services.tor.client.enable = false;` implied `SocksPort 0`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-33-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(exarkun): `"nixpkgs-19.03pre155111.6ab21f44861"`
 - nixpkgs: `/home/exarkun/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48622
