From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify + PulseAudio : No Sound
Date: Fri, 12 Jul 2019 23:06:49 +0000
Message-ID: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

You know the deal :(
This has been happening with a lot of my apps with PulseAudio recently. I'm getting no sound from the app and PulseAudio doesn't even seem to detect Spotify.

### Steps to reproduce

```nix
# configuration.nix
{
  hardware.pulseaudio.enable = true;
  environment.systemPackages = with pkgs; [spotify];
}
```

## Technical details

```sh
 - system: `"x86_64-linux"`                
 - host os: `Linux 4.19.57, NixOS, 19.09pre184855.beff2f8d75e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(camus): `"home-manager, nextbookit, nixos-mio"`
 - channels(root): `"home-manager, nixos-19.09pre184855.beff2f8d75e, nixos-hardware, nixos-stable-18.09.2574.a7e559a5504"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64686
