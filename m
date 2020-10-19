From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] Unable to start kodi on aarch64 (rasbpberry pi 4)
Date: Mon, 19 Oct 2020 22:16:12 +0000
Message-ID: <84872.c712472331@nixpkgs.nixlore.dev>
In-Reply-To: <84872@nixpkgs.nixlore.dev>
References: <84872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84872#issuecomment-712472331
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

i have the same issue with `20.03` and `20.09` (on Raspberry Pi 3 B)

---

it took about 10 hours for `nixos-rebuild switch` to complete after adding this line to my `configuration.nix`

```nix
{
  services.xserver.desktopManager.kodi.enable = true;
  # ...
}
```

---

my guess was because X server is not enabled, so i try to add this to my `configuration.nix`

```nix
{
  services.xserver.enable = true;
  # ...
}
````

but `nixos-rebuild switch` can't build

```
building Nix...
building the system configuration...
error: Package ‘xf86-video-vmware-13.3.0’ in /nix/store/w31ncrx93r5pd1axzjavhyv8xihi1yk7-nixos-20.03.3129.d3784204ba1/nixos/pkgs/servers/x11/xorg/default.nix:2305 is not supported on ‘aarch64-linux’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
