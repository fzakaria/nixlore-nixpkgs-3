From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redshift service cannot access the display (with workaround)
Date: Fri, 22 Apr 2016 02:18:19 +0000
Message-ID: <14882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14882
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Redshift starts and immediately exits due to having insufficient access to X11. This is new as of:
- https://github.com/NixOS/nixpkgs/issues/14623
- https://github.com/NixOS/nixpkgs/commit/b6de72513f632bed4c16a15096a56868e711ffe4
- https://github.com/NixOS/nixpkgs/commit/659c41a7d59d8354c58dccf5b97637b6a633aed9
### Steps to reproduce
1. Enable Redshift

``` nix
{
  services.redshift = {
    enable = true;
    latitude = "30.25";
    longitude = "-97.75";
    temperature.night = 1900;
  };
}
```
1. Start it ...

```
Apr 21 21:11:38 NdNdNx systemd[1]: Started Redshift colour temperature adjuster.
Apr 21 21:11:38 NdNdNx redshift[2584]: No protocol specified
Apr 21 21:11:38 NdNdNx redshift[2584]: `RANDR Query Version' returned error -1
Apr 21 21:11:38 NdNdNx redshift[2584]: Initialization of randr failed.
Apr 21 21:11:38 NdNdNx redshift[2584]: Trying next method...
Apr 21 21:11:38 NdNdNx redshift[2584]: No protocol specified
Apr 21 21:11:38 NdNdNx redshift[2584]: X request failed: XOpenDisplay
Apr 21 21:11:38 NdNdNx redshift[2584]: Initialization of vidmode failed.
Apr 21 21:11:38 NdNdNx redshift[2584]: Trying next method...
Apr 21 21:11:38 NdNdNx redshift[2584]: No more methods to try.
Apr 21 21:11:38 NdNdNx systemd[1]: redshift.service: Main process exited, code=exited, status=1/FAILURE
Apr 21 21:11:38 NdNdNx systemd[1]: redshift.service: Unit entered failed state.
Apr 21 21:11:38 NdNdNx systemd[1]: redshift.service: Failed with result 'exit-code'.
```
## Workaround:

Override and specify an XAUTHORITY file it can use.

A more proper fix would be having redshift run as a user service, I believe. While we're at it, it probably shouldn't be running as root.

``` nix
{
  systemd.services.redshift.environment = {
    XAUTHORITY = "/home/grahamc/.Xauthority"; # Use %h and a user-service somehow
  };
}
```
## Technical details
- System: `16.03.616.4ac4b35 (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.03.616.4ac4b35"`

---

Related issue: https://github.com/NixOS/nixpkgs/pull/10018

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14882
