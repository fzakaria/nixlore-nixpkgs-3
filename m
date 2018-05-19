From: "CommunicationAnimale" <CommunicationAnimale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/thinkfan: use non-deprecated keywords in config file.
Date: Sat, 19 May 2018 13:21:16 +0000
Message-ID: <40768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40768
X-GitHub-Login: CommunicationAnimale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently, the thinkfan config written by nix is not being correctly read as it uses the deprecated keyword `sensor` (see <https://man.cx/thinkfan(1)>). For instance, if I add the following expression to my configuration.nix file:
```
services.thinkfan = {
  enable = true;
  sensor = "/sys/devices/virtual/hwmon/hwmon0/temp1_input";
};
```
thinkfan will print error messages in `journalctl`:
```
May 19 11:38:29 nixos thinkfan[1067]: thinkfan 0.9.1 starting...
May 19 11:38:29 nixos systemd[1]: Started Thinkfan.
May 19 11:38:29 nixos thinkfan[1067]: /nix/store/sj9nqnwyjk36g7q8mq6iyy1dhv2wmjck-thinkfan.conf:35:sensor /sys/devices/virtual/hwmon/hwmon0/temp1_input (0, 10, 15, >
May 19 11:38:29 nixos thinkfan[1067]: WARNING: The `sensor' keyword is deprecated. Please use the `hwmon' or `tp_thermal' keywords instead!
```
What's more, thinkfan may read temperatures from multiple sensors, and offers an option to specify the fan.

###### Things done
**The change is breaking**. However since the previous way of doing it does not really work in practice I think it is the way to go.

I modified the configuration options of the thinkfan service to allow multiple thermal sensors (in `services.thinkfan.sensors`) and removed the hard-coded `sensor` keyword.

To note:
1. in the description of the keyword `sensor`, I noted that thinkfan may monitor hard drives temperatures if it had been compiled with the `USE_ATASMART` file, but I didn't enable this flag because thinkfan author's notes : "Enable libatasmart to read temperatures directly from hard disks. Use this only when you really need it, since libatasmart is unreasonably CPU-intensive."

2. I did not test these changes, I do not know how to test services.

3. Maybe it would be better to leave the defaults empty: an incorrect configuration for a given system may lead to overheating (and permanent damage). Nevertheless, I left it the way it was, I expect thinkfan users to be quite knowledgeable, and defaults may therefore serve as examples.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40768
base-commit: 70c60a2fdca8b8acfe77e7ceffe56fe98c9370a4
