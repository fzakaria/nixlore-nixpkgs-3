From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift, localtime can't talk to geoclue
Date: Wed, 08 Aug 2018 16:17:20 +0000
Message-ID: <44725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44725
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm not entirely sure when this started happening, but I now see the following in my logs.

redshift:
```
Aug 08 17:07:30 clipper redshift[13309]: Using method `randr'.
Aug 08 17:07:30 clipper redshift[13309]: Waiting for initial location to become available...
Aug 08 17:07:33 clipper redshift[13309]: Unable to start GeoClue client: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying.
Aug 08 17:07:33 clipper redshift[13309]: Unable to get location from provider.
Aug 08 17:07:33 clipper systemd[5545]: redshift.service: Main process exited, code=exited, status=1/FAILURE
Aug 08 17:07:33 clipper systemd[5545]: redshift.service: Failed with result 'exit-code'.
```

localtime:
```
Aug 08 17:10:21 clipper localtimed[17261]: Failed to start GeoClue2 Client: 'localtimed' disallowed, no agent for UID 1001
Aug 08 17:10:21 clipper systemd[1]: localtime.service: Main process exited, code=exited, status=1/FAILURE
Aug 08 17:10:21 clipper systemd[1]: localtime.service: Failed with result 'exit-code'.
```

This seems to be an old issue that's recurred, see e.g. https://github.com/jonls/redshift/issues/158. The last comment has this message, and suggests that the issue may have started between geoclue 2.4.7-1 and 2.4.10-1. Previous commenters seem to have a different issue (which it seems like we should also have, since I can't find that we install the `redshift` `.desktop` files anywhere, possibly because the module doesn't add `redshift` to `environment.systemPackages`).

The localtime dev also seems to have noticed this issue: https://github.com/Stebalien/localtime/issues/6

### Steps to reproduce

Try
```
services.redshift = {
  enable = true;
  provider = "geoclue2";
};
```
or
```
services.localtime.enable = true;
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.59, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(michael): `""`
 - channels(root): `"nixos-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44725
