From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: authorizeClient is deprecated for v3 hidden services
Date: Tue, 17 Mar 2020 17:10:50 +0000
Message-ID: <82790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82790
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `services.tor.hiddenServices.<name>.authorizeClient` option, when used, doesn't work and causes an error message.
`journalctl -u tor -e` gives the following lines:
```
[warn] Hidden service option HiddenServiceAuthorizeClient is incompatible with version 3 of service in /var/lib/tor/onion/www
[warn] For v3 onion service client authorization, please read the 'CLIENT AUTHORIZATION' section in the manual.
[warn] Failed to parse/validate config: Failed to configure rendezvous options. See logs for details.
[err] Reading config failed--see warnings above.
```
Evidently the new v3 hidden services need a new way to authorize them. I'm not sure exactly how they work.
**To Reproduce**
Steps to reproduce the behavior:
1.
```
services.tor.enable = true
services.tor.hiddenServices.www = {
    map = [ { port = 80; } ];
    authorizeClient = {authType = "basic"; clientNames = ["AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"]; }; }; 
};
```
3. `sudo nixos-rebuild switch` then `journalctl -u tor -e`

**Expected behavior**
I expected the hidden service to work with the given options.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23-gnu, NixOS, 20.03beta591.99a3d7a86fc (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta591.99a3d7a86fc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixos.tor
# a list of nixos modules affected by the problem
module: security.tor
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82790
