From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mattermost service does not evaluate on NixOS-18.09
Date: Sat, 12 Jan 2019 11:44:41 +0000
Message-ID: <53835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53835
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The mattermost service is broken on NixOS-18.09 due to the use of unicode in `"${pkgs.mattermost}/config/config.json"`: `/nix/store/l2gkfx189240rbgwa755m4c7ffmnrc9b-mattermost-5.4.0/config/config.json` and fails with: `"error: \u characters in JSON strings are currently not supported"`.
Ping @fpletz.

### Steps to reproduce

Try to build a NixOS configuration with:
```
services.mattermost = {
    enable = true;
    siteUrl = "https://example.com";
}
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(sepp): `"nixos-17.09-17.09.3204.d16ffa15090"`
 - channels(root): `"nixos-18.09.1853.c2950341d03, nixos-18.09-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53835
