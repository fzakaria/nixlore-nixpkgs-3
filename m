From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] softether: add vpnserver.settings option
Date: Wed, 30 Oct 2019 12:44:17 +0000
Message-ID: <72296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72296
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently softether needs to be configured through the cli `vpncmd`, which is both confusing and not reproducible easily. The configuration file is *mostly* compatible with nixos objects/hashmaps/dicts, with the exception that the configuration file includes types, and differentiates between `string` and `byte`.

Semantics for `softether.settings` worked off of NixOS/rfcs#42

Looking for advice on how to approach typed options, a lot of the time defaults are good enough, but something I've run into is that the hashed password must be a `byte` type.

What i'm doing right now is using an object: `{type="byte"; value="whatever==="}`

Example nixos configuration:
```nix
services.softether = { 
	enable = true; 
	vpnserver = { 
		enable = true; 
		settings.root = { 
			LocalBridgeList.LocalBridge0 = { 
				DeviceName = "soft"; 
				HubName = "DEFAULT"; 
				TapMode = true; 
			}; 
			ListenerList.Listener0 = { 
				Enabled = true; 
				Port = 5555; 
			}; 
			VirtualHUB.DEFAULT = { 
				Online = true; 
				SecurityAccountDatabase.UserList.Ridl3y = { 
					AuthNtLmSecureHash = {type="byte"; value="aaaaaaaaaaaaaaaaaaaaaa==";}; 
					AuthPassword = {type="byte"; value="aaaaaaaaaaaaaaaaaaaaaaaaaaa=";}; 
					AuthType = 1; 
				}; 
			}; 
		}; 
	}; 
}
```
Turns into:
```
declare root
{
        declare ListenerList
        {
                declare Listener0
                {
                        bool Enabled true
                        uint Port 5555
                }
        }
        declare LocalBridgeList
        {
                declare LocalBridge0
                {
                        string DeviceName soft
                        string HubName DEFAULT
                        bool TapMode true
                }
        }
        declare ServerConfiguration
        {
        }
        declare VirtualHUB
        {
                declare DEFAULT
                {
                        bool Online true
                        declare SecurityAccountDatabase
                        {
                                declare UserList
                                {
                                        declare Ridl3y
                                        {
                                                byte AuthNtLmSecureHash aaaaaaaaaaaaaaaaaaaaaa==
                                                byte AuthPassword aaaaaaaaaaaaaaaaaaaaaaaaaaa=
                                                uint AuthType 1
                                        }
                                }
                        }
                }
        }
}
```
###### TODO:
- [ ] maybe better type specification
- [x] figure out how to specify default values, and which values should be default, and which values are autofilled on app startup
- [x] mutable vs immutable configs (see [`znc/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/znc/default.nix))

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72296
base-commit: 141b2b111d7aa5f8132edd0fc4f78fb2c2402ebb
