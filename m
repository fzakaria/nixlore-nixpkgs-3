From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mate weather applet fails to get weather
Date: Wed, 09 Jan 2019 14:18:24 +0000
Message-ID: <53700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53700
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The weather applet included in mate-applets fails to download weather information. It just shows "0°F", or sometimes "--" instead. I've tried setting it to different cities all over the world, none of them work.

Interestingly, for UK cities, I get see the following in `journalctl -xe`, perhaps it fails for a similar reason on other cities (though I don't see an error message for these):

```
.mateweather-ap[NNNN]: Failed to get Met Office forecast data: 6 TLS/SSL support not available; install glib-networking.
```

### Steps to reproduce

Install the weather applet in MATE and try to get it to show anything useful.

I've tried adding `glib-networking` to the `buildInputs` of both `mate-applets` and `libmateweather`, but it doesn't help at all.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03pre165037.eebd1a92637 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(shane): `""`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53700
