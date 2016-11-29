From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Fix asterisk & asterisk: 13.6.0 -> 14.1.2
Date: Tue, 29 Nov 2016 10:28:21 +0000
Message-ID: <20788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20788
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bring back Asterisk Telephony Server to NixOS. #18856 

- Fix bug in skel creation
- Update to newest version
- Compile with modules lua, pjsip and format_mp3 (e.g. for musiconhold)
- Use /etc/asterisk instead of direct linkt to etc in nixstore (otherwise you have to restart asterisk to reload config changes)
- Add NixOS-Option to use some of the default config files.

Example Configuration to use Asterisk on NixOS could be something like this:
```
{ config, pkgs, lib, ... }:

{
  services.asterisk = {
    enable = true;
    # asterisk.conf here:
    extraConfig = ''
      [options]
      documentation_language = en_US

      [compat]
      pbx_realtime=1.6
      res_agi=1.6
      app_set=1.6

    '';
    confFiles = { # Put not asterisk.conf here
      "agents.conf" = builtins.readFile asterisk/conf/agents.conf;
      "dundi.conf" = builtins.readFile asterisk/conf/dundi.conf;
      "extensions.lua" = builtins.readFile asterisk/conf/extensions.lua;
      "manager.conf" = builtins.readFile asterisk/conf/manager.conf;
      "musiconhold.conf" = builtins.readFile asterisk/conf/musiconhold.conf;
      "sip.conf" = builtins.readFile asterisk/conf/sip.conf + builtins.readFile asterisk/conf/my-sip.conf;
      "voicemail.conf" = builtins.readFile asterisk/conf/voicemail.conf;
      "myconfig.conf" = ''
          ;;Some Asterisk options
      '';
    };
    # useTheseDefaultConfFiles = [
    #   "phone.conf"
    #   "unistim.conf"
    # ];
  };

  networking.firewall.allowedTCPPorts = [ 5060 5600 ];
  networking.firewall.allowedUDPPorts = [ 5060 5600 2048 2051 2727 4569 5036 53357 ];
  networking.firewall.allowedUDPPortRanges = [ { from = 10000; to = 20000; } ];
}
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20788
base-commit: 9890563ae2f70ded5f7c268b535f7f17e92567af
