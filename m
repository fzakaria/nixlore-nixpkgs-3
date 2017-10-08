From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager unable to save OpenVPN settings properly
Date: Sun, 08 Oct 2017 20:49:43 +0000
Message-ID: <30235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30235
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NetworkManager unable to save OpenVPN setting

### Steps to reproduce

Try to import previously working fine OpenVPN configuration - it will fail on cert file saving, setting `ca` key to both `ca` and `cert` and nothing to `private key`

## Technical details

* System: 18.03pre117327.3fe7cddc30 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: (run `"18.03pre117327.3fe7cddc30"`)
* Sandboxing enabled: yes

```
Oct 08 22:41:58 odyssey.otwiera.cz .nm-connection-[13784]: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

Possibly related to 
https://github.com/NixOS/nixpkgs/issues/2448

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30235
