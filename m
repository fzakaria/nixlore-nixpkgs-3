From: "GauthierPLM" <GauthierPLM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift continuously fails
Date: Thu, 02 Mar 2017 00:13:46 +0000
Message-ID: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363
X-GitHub-Login: GauthierPLM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When Redshift is enabled with the latitude and longitude specified, it spam logs with the following error messages:

```Mar 02 01:09:07 gauthier-nixos systemd[1925]: redshift.service: Service hold-off time over, scheduling restart.
Mar 02 01:09:07 gauthier-nixos systemd[1925]: Stopped Redshift colour temperature adjuster.
Mar 02 01:09:07 gauthier-nixos systemd[1925]: Started Redshift colour temperature adjuster.
Mar 02 01:09:07 gauthier-nixos redshift[9786]: No protocol specified
Mar 02 01:09:07 gauthier-nixos redshift[9786]: `RANDR Query Version' returned error -1
Mar 02 01:09:07 gauthier-nixos redshift[9786]: Initialization of randr failed.
Mar 02 01:09:07 gauthier-nixos redshift[9786]: Trying next method...
Mar 02 01:09:07 gauthier-nixos redshift[9786]: No protocol specified
Mar 02 01:09:07 gauthier-nixos redshift[9786]: X request failed: XOpenDisplay
Mar 02 01:09:07 gauthier-nixos redshift[9786]: Initialization of vidmode failed.
Mar 02 01:09:07 gauthier-nixos redshift[9786]: Trying next method...
Mar 02 01:09:07 gauthier-nixos redshift[9786]: No more methods to try.
Mar 02 01:09:07 gauthier-nixos systemd[1925]: redshift.service: Main process exited, code=exited, status=1/FAILURE
Mar 02 01:09:07 gauthier-nixos systemd[1925]: redshift.service: Unit entered failed state.
Mar 02 01:09:07 gauthier-nixos systemd[1925]: redshift.service: Failed with result 'exit-code'.
```

However, Redshift work as my screen is yellowed and nothing looks wrong about it.

### Steps to reproduce

Enable Redshift and specify latitude & longitude. This is my config:

```  services.redshift.enable = true;
  services.redshift.latitude = "47.21806";
  services.redshift.longitude = "-1.55278";
```

## Technical details

* System: 17.03pre101839.53a2baa (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23363
