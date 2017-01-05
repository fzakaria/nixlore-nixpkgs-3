From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Gajim OMEMO
Date: Thu, 05 Jan 2017 21:47:01 +0000
Message-ID: <21692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21692
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[OMEMO](https://conversations.im/xeps/multi-end.html) is a proposed end-to-end encryption scheme for XMPP that [Gajim supports via a plugin](https://dev.gajim.org/gajim/gajim-plugins/wikis/OmemoGajimPlugin). This plugin can be installed into user's home directories with Gajim's built-in plugin manager, but this does not work because the plugin cannot find the needed python modules.

```
01/05/2017 15:32:08 (E) gajim.plugin_system.omemo No module named google.protobuf
01/05/2017 15:32:08 (E) gajim.plugin_system.omemo No module named axolotl
```

I was able to get this working by placing
```
{
  packageOverrides = pkgs_: with pkgs_;
  {
     omemo = python27.withPackages (ps: with ps; [cryptography python-axolotl python-axolotl-gajimcurve25519 qrcode]);
  };
}
```
in `~/.nixpkgs/config.nix` and running `nix-env -iA nixpkgs.omemo`. Finally, running `PYTHONPATH="$HOME/.nix-profile/lib/python2.7/site-packages" gajim` made the plugin usable.

In Debian, there is a nice package called `gajim-omemo` which allows the admin to install the plugin globally and the users need only _enable_ it via Gajim's plugin manager.

Adding such a package to `nixpkgs` could make using OMEMO much easier by removing the need for manually setting `PYTHONPATH`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21692
