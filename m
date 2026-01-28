From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Wed, 28 Jan 2026 09:55:37 +0000
Message-ID: <77485.c3810224925@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-3810224925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the polkit file looks fine:
```ShellSession
$ grep xfpm-power-backlight-helper $(nix-build -A xfce4-power-manager)/share/polkit-1/actions/org.xfce.power.policy
    <annotate key="org.freedesktop.policykit.exec.path">/run/current-system/sw/bin/xfpm-power-backlight-helper</annotate>
```
And it is installed by default:

https://github.com/NixOS/nixpkgs/blob/a635b5ee0773f24d5ff98157339b9560d4d07ef7/nixos/modules/services/x11/desktop-managers/xfce.nix#L149

Do you have `powerManagement.enable`?

https://github.com/NixOS/nixpkgs/blob/a635b5ee0773f24d5ff98157339b9560d4d07ef7/nixos/modules/config/power-management.nix#L18
