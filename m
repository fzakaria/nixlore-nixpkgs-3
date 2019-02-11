From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant doesn't build on unstable
Date: Mon, 11 Feb 2019 21:30:36 +0000
Message-ID: <55527.c462502208@nixpkgs.nixlore.dev>
In-Reply-To: <55527@nixpkgs.nixlore.dev>
References: <55527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55527#issuecomment-462502208
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your answer ! Sorry for not mentioning you when I opened the issue (I sort of thought it was automatic)...

I do have a specific configuration because my `lifx` lights were not detected because of an import problem (which reminds me I should have opened an issue/fix at the time...). I didn't think this was causing the problem because I didn't see it in the stack trace...

For the record, I had the following stack trace with the lifx component:
```
 Traceback (most recent call last)
   File "/nix/store/mkgffgcfk63fkrqz1f7pnfyms1ffq91j-homeassistant-0.86.4/lib/python3.7/site-packages/homeassistant/helpers/entity_platform.py", line 128, in _async_setup_platform
     SLOW_SETUP_MAX_WAIT, loop=hass.loop)
   File "/nix/store/ydk0mfpvn9smcmn72wc9i20slv1d2b79-python3-3.7.2/lib/python3.7/asyncio/tasks.py", line 416, in wait_for
     return fut.result()
   File "/nix/store/mkgffgcfk63fkrqz1f7pnfyms1ffq91j-homeassistant-0.86.4/lib/python3.7/site-packages/homeassistant/components/light/lifx.py", line 157, in async_setup_entry
     lifx_manager = LIFXManager(hass, async_add_entities)
   File "/nix/store/mkgffgcfk63fkrqz1f7pnfyms1ffq91j-homeassistant-0.86.4/lib/python3.7/site-packages/homeassistant/components/light/lifx.py", line 211, in __init__
     self.effects_conductor = aiolifx_effects().Conductor(loop=hass.loop)
   File "/nix/store/mkgffgcfk63fkrqz1f7pnfyms1ffq91j-homeassistant-0.86.4/lib/python3.7/site-packages/homeassistant/components/light/lifx.py", line 129, in aiolifx_effects
     import aiolifx_effects as aiolifx_effects_module
 ModuleNotFoundError
```
I use the following configuration to build the home-assistant (where `aiolifx/default.nix` and `aiolifx_effects/default.nix` are python packages I will try to submit upstream - both build correctly):
```nix
{config, pkgs, ...}:
with pkgs.python3Packages;
let
unstable = import <unstable> {};
python = unstable.python3.override {
    packageOverrides = self: super: rec {
      aiolifx = super.callPackage ./hass/lifx/aiolifx/default.nix { };
      aiolifx_effects = super.callPackage ./hass/lifx/aiolifx_effects/default.nix { };
    };
  };
in
{
      services.home-assistant = {
        enable = true;
        # package = unstable.home-assistant;
        package = unstable.home-assistant.override {
          extraPackages = ps: with ps; [
            xmltodict
            distro
            python.pkgs."aiolifx_effects"
            # pyopenuv
          ];
        };
        autoExtraComponents = true;
    };
}
```
Unstable is the current unstable channel (`nix-channel --add unstable https://nixos.org/channels/nixos-unstable unstable`).

If I switch back to original unstable.home-assistant, it works.

Am I missing something ?
