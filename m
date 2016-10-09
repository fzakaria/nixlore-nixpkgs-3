From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] HylaFAX+: init at 5.5.8
Date: Sun, 09 Oct 2016 14:34:16 +0000
Message-ID: <19392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19392
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

trees?
###### Things done

Receiving and sending faxes works.
Email redirection works.
Optional hfaxd client-server service works (mostly for LAN clients) and some local GUIs.

Configuration is somewhat manual\interactive due to the nature of the hardware:
- 1. In _configuration.nix_: `services.hylafaxp.enable = true;`
- 2. As root: _faxsetup_.
- 3. Copy _/var/spool/hylafax/etc/config_ and _/var/spool/hylafax/etc/config.tty*_ to _configuration.nix_. e.g.

```
  services.hylafaxp = {
    enable = true;
    config = ''
      LogFacility:                daemon
      CountryCode:                011
      AreaCode:           01
      LongDistancePrefix: 1
      InternationalPrefix:        011
      DialStringRules:    etc/dialrules
      ServerTracing:              1
    '';
    devs = {
      ttyACM0 = ''
        CountryCode:        011
        AreaCode:       01
        FAXNumber:      12345678
        LongDistancePrefix: 1
        InternationalPrefix:    011
        DialStringRules:    etc/dialrules
        ServerTracing:      1
        SessionTracing:     0xFFF
        RecvFileMode:       0600
        LogFileMode:        0600
        DeviceMode:     0600
        RingsBeforeAnswer:  5
        SpeakerVolume:      off
        GettyArgs:      "-h %l dx_%s"
        LocalIdentifier:    companyOrHome
        TagLineFont:        etc/LiberationSans-25.pcf
        TagLineFormat:      "From %%l|%c|Page %%P of %%T"
        MaxRecvPages:       25
        #
        #
        # Modem-related stuff: should reflect modem command interface
        # and hardware connection/cabling (e.g. flow control).
        #
        ModemType:      Class1      # use this to supply a hint
        ModemRate:      19200       # rate for DCE-DTE communication
        ModemFlowControl:   rtscts      # default
        #
        ModemNoFlowCmd:     AT&K0       # setup no flow control
        ModemHardFlowCmd:   AT&K3       # setup hardware flow control
        ModemSoftFlowCmd:   AT&K4       # setup software flow control
        ModemSetupDTRCmd:   AT&D2       # setup so DTR drop resets modem
        ModemSetupDCDCmd:   AT&C1       # setup so DCD reflects carrier (or not)
        #
        ModemMfrQueryCmd:   !Rockwell
        ModemModelQueryCmd: !RC288DPi
        ModemRevQueryCmd:   ATI3        # product information
        #
        ModemDialCmd:       ATDT%s      # T for tone dialing
      '';
    };
  };
```
- 4. _nixos-rebuild switch_.

This will produce persistent results between reboot & updates.
- 5. (Optional) For email dispatching, it's enough to add:

```
    faxDispatch = ''
      SENDTO=myemail@mydomain.com;
      FILETYPE=pdf;
    '';
```

to services.hylafaxp and

```
  services.postfix = {
    enable = true;
    setSendmail = true;
  };
```
- 6. (Optional) For the client-server protocol service, adding

```
    hfaxd = {
      enable = true;
      hosts = ''
        localhost
        127.0.0.1
      '';
    };
```

to services.hylafaxp should be sufficient for local access. See faxadduser for LAN clients and passwords.

I've only tested one soft-modem, but I wrote the module to support multiple modems.

Built and tested with `nixos-rebuild switch -I nixpkgs=/home/user/nixpkgs`.
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note: HylaFAX vs. HylaFAX+ is 2012 vs. 2016.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19392
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
