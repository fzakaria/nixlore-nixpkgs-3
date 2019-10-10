From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK2 / XFCE 4.14 Adwaita and Adwaita-dark theme has colors mixed up
Date: Thu, 10 Oct 2019 18:15:54 +0000
Message-ID: <70922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70922
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related to #68977.

![Screenshot_2019-10-10_13-33-30](https://user-images.githubusercontent.com/106511/66594369-0506c780-eb67-11e9-9e3c-a3330f5d4ee4.png)

If you look at this screenshot you can see that the hexchat text box has a blue color, which is supposed to be the "selection" color. When I select text in the text box, I cannot see it, because it is the same color as the background.

Further, if you look at the task bar, that is a CPU graph, and you can see that one of the bars is 100%. However it is difficult to see because instead of being the blue color, it is the gray color. In fact these colors are exactly swapped - the hexchat text box should be the color of the cpu graph bar and vice versa.

This is a regression after doing a `nixos-rebuild switch --upgrade` in the unstable channel, from `19.09pre192418.e19054ab3cd` to `20.03pre196201.07d4df59626`.

**To Reproduce**
1. `services.xserver.desktopManager.xfce4-14.enable = true;`
2. add hexchat and     xfce.xfce4-cpugraph-plugin to system packages
3. select Adwaita-dark in the Appearances settings

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.20, NixOS, 20.03pre196201.07d4df59626 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre196201.07d4df59626"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70922
