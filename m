From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3pystatus: pulseaudio module fails to work due to missing library error
Date: Wed, 08 Apr 2020 19:17:15 +0000
Message-ID: <84744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84744
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If the `pulseaudio` module is added to one's i3pystatus config on NixOS it returns the error:

```bash
pulseaudio: Fatal Error - OSError(libpulse.so.0: cannot open shared object file: No such file or directory)
```

. Oh and by the way I do have pulseaudio enabled, along with sound, in my `/etc/nixos/configuration.nix` file.

### Steps to reproduce
In one's i3pystatus config, add the line:

```python
status.register("pulseaudio")
```

then reload your i3 bar.


## Technical details

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.09pre218613.ae6bdcc5358 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(fusion809): `"nixos-20.09pre220217.39247f8d04c, nixos-unstable"`
 - channels(root): `"nixos-20.09pre220217.39247f8d04c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

@igsha pinging you as you're listed as the i3pystatus package's maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84744
