From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird U2F support doesn't work
Date: Tue, 12 May 2020 13:06:39 +0000
Message-ID: <87642.c627331278@nixpkgs.nixlore.dev>
In-Reply-To: <87642@nixpkgs.nixlore.dev>
References: <87642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87642#issuecomment-627331278
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note I'm having the same issue. Yubikey works in Firefox but not in Thunderbird

```
nixos-option hardware.u2f.enable
Value:
false

Default:
false
//...
```

Looks like I don't have that enabled but that doesn't explain why it works for Firefox but not for Thunderbird :thinking: 

I'll enable it and try some time soon.

---

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager, nixos-20.09pre223023.fce7562cf46, nixos-hardware"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Firefox and thunderbird are just as is from `pkgs`

```
nixos-option environment.systemPackages | grep -i thunderbird
  text = "[ pkgs.firefox pkgs.thunderbird ]";
```
