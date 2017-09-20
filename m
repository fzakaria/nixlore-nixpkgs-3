From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.wireless.networks.<name>.extraConfig
Date: Wed, 20 Sep 2017 23:24:41 +0000
Message-ID: <29622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29622
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a proposal:
I think it would be nice to have an `extraConfig` option for each network in `networking.wireless.networks`, which simply adds a string to the file generated in [wpa_supplicant.nix](https://github.com/NixOS/nixpkgs/blob/release-17.03/nixos/modules/services/networking/wpa_supplicant.nix).
Maybe, one should also have an option to neither set a `psk` nor set `key_mgmt=NONE`.
This could for example be useful to declaratively specify an eduroam network used by universities. This is an example configuration:
```
network={
    ssid="eduroam"
    key_mgmt=WPA-EAP
    eap=TTLS
    identity="XXXX@eduroam.mwn.de"
    subject_match="radius.lrz.de"
    anonymous_identity="anonymous@mwn.de"
    password="XXXXX"
    ca_cert="/etc/ssl/certs/dtag_root.crt"
    phase2="auth=PAP"
}
```
(taken from [#8332](https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-151471917))

Another possibility is to allow `networking.wireless.networks.<name>` to be a string which is inserted without modification in a `network={ ... }` block.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29622
