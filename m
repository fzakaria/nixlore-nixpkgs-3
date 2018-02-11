From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling TCP stream to PulseAudio does not configure the firewall
Date: Sun, 11 Feb 2018 16:47:14 +0000
Message-ID: <34852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34852
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello and thank you for this wonderful project! Now for the issue, I feel like setting `hardware.pulseaudio.tcp.enable = true` should make the firewall allow the default port for PulseAudio TCP streaming (4713).

### Steps to reproduce

- Have the following config:
```nix
{
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = []; # or anything without 4713

  pulseaudio = {
    enable = true;

    tcp = {
      enable = true;
      anonymousClients.allowAll = true;
    };
  };
}
```

- Try to have stream from another computer
- See that it won't work :'-(

Adding 4713 to `networking.firewall.allowedTCPPorts` does fix the problem.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2987.59890bb1351 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2987.59890bb1351"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34852
